import 'dart:io' show File;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart' show Clipboard, ClipboardData;
import 'package:flutter/material.dart' show Rect;
import 'package:path_provider/path_provider.dart';
import 'package:dio/dio.dart';
import 'package:share_plus/share_plus.dart';

/// Result object for Native Share Sheet (matches React result structure).
class QShareResult {
  final String status; // "shared", "copied", "cancelled", "unsupported", "error"
  final String message;
  final Map<String, dynamic> data;

  const QShareResult({
    required this.status,
    this.message = '',
    this.data = const {},
  });

  bool get isSuccess => status == 'shared' || status == 'copied';

  Map<String, dynamic> toMap() => {
    'status': status,
    'message': message,
    ...data,
  };

  @override
  String toString() =>
      'QShareResult(status: $status, message: $message, data: $data)';
}

/// Native Share Sheet utility for Device & Platform (DP-001).
///
/// Dispatches to the OS share sheet via share_plus on iOS, Android, macOS,
/// Windows, Linux, and Web. If sharing is unavailable on desktop or in an
/// insecure/unsupported browser context, falls back to copying the share
/// content to the system clipboard (matching React's fallbackToClipboard).
class QNativeShare {
  static final Dio _dio = Dio(BaseOptions(
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 15),
  ));

  /// Presents the system native share sheet.
  static Future<QShareResult> share({
    String? title,
    String? text,
    String? url,
    String? subject,
    String? imagePath,
    String? filePath,
    String? appLinkText,
    bool includeAppLink = false,
    bool fallbackToClipboard = true,
    Rect? ipadAnchorRect,
  }) async {
    // 1. Build combined body text (matching React logic)
    final textParts = <String>[];
    if (text != null && text.trim().isNotEmpty) {
      textParts.add(text.trim());
    }
    if (includeAppLink && appLinkText != null && appLinkText.trim().isNotEmpty) {
      textParts.add(appLinkText.trim());
    }
    final bodyText = textParts.join('\n');

    // 2. Build full payload for text/url
    final contentParts = <String>[];
    if (title != null && title.trim().isNotEmpty) {
      contentParts.add(title.trim());
    }
    if (bodyText.isNotEmpty) {
      contentParts.add(bodyText);
    }
    if (url != null && url.trim().isNotEmpty) {
      contentParts.add(url.trim());
    }

    final mediaUrl = (imagePath != null && imagePath.trim().isNotEmpty)
        ? imagePath.trim()
        : (filePath != null && filePath.trim().isNotEmpty)
            ? filePath.trim()
            : null;

    final hasMedia = mediaUrl != null && mediaUrl.isNotEmpty;

    // 3. Check for empty payload
    if (contentParts.isEmpty && !hasMedia) {
      return const QShareResult(
        status: 'error',
        message: 'Nothing to share — provide at least Title, Text, URL, Image, or File.',
      );
    }

    // 4. Download / resolve media files for native platforms
    final xFiles = <XFile>[];
    if (!kIsWeb && hasMedia) {
      try {
        final file = await _resolveOrDownloadFile(mediaUrl);
        if (file != null && await file.exists()) {
          xFiles.add(XFile(file.path));
        }
      } catch (e) {
        // If media download fails but text exists, append media link to text
        if (contentParts.isNotEmpty) {
          contentParts.add(mediaUrl);
        } else {
          return QShareResult(
            status: 'error',
            message: 'Failed to download media for share: $e',
          );
        }
      }
    } else if (kIsWeb && hasMedia) {
      // On web, append media URL to shared content if not already present
      if (!contentParts.contains(mediaUrl)) {
        contentParts.add(mediaUrl);
      }
    }

    final combinedShareString = contentParts.join('\n');

    // 5. Default iPad Popover Anchor Rect
    final originRect = ipadAnchorRect ?? const Rect.fromLTWH(0, 0, 100, 100);

    // 6. Invoke share_plus
    try {
      ShareResult result;
      final effectiveSubject =
          (subject != null && subject.trim().isNotEmpty) ? subject.trim() : title;

      // ignore: deprecated_member_use
      if (xFiles.isNotEmpty) {
        // ignore: deprecated_member_use
        result = await Share.shareXFiles(
          xFiles,
          text: combinedShareString.isNotEmpty ? combinedShareString : null,
          subject: effectiveSubject,
          sharePositionOrigin: originRect,
        );
      } else {
        // ignore: deprecated_member_use
        result = await Share.share(
          combinedShareString,
          subject: effectiveSubject,
          sharePositionOrigin: originRect,
        );
      }

      switch (result.status) {
        case ShareResultStatus.success:
          return QShareResult(
            status: 'shared',
            message: 'Shared successfully',
            data: {'raw': result.raw},
          );
        case ShareResultStatus.dismissed:
          return const QShareResult(
            status: 'cancelled',
            message: 'User dismissed the share sheet.',
          );
        case ShareResultStatus.unavailable:
          if (fallbackToClipboard && combinedShareString.isNotEmpty) {
            await Clipboard.setData(ClipboardData(text: combinedShareString));
            return QShareResult(
              status: 'copied',
              message: 'Share unavailable; copied text to clipboard instead.',
              data: {'text': combinedShareString},
            );
          }
          return const QShareResult(
            status: 'unsupported',
            message: 'Sharing is not supported on this platform.',
          );
      }
    } catch (err) {
      // Catch platform-level errors and fall back to clipboard if requested
      if (fallbackToClipboard && combinedShareString.isNotEmpty) {
        try {
          await Clipboard.setData(ClipboardData(text: combinedShareString));
          return QShareResult(
            status: 'copied',
            message: 'Share failed ($err); copied text to clipboard instead.',
            data: {'text': combinedShareString},
          );
        } catch (_) {}
      }
      return QShareResult(
        status: 'error',
        message: 'Share error: $err',
      );
    }
  }

  /// Downloads remote URLs (http/https) to temp cache, or returns local file.
  static Future<File?> _resolveOrDownloadFile(String urlOrPath) async {
    if (urlOrPath.startsWith('http://') || urlOrPath.startsWith('https://')) {
      final tempDir = await getTemporaryDirectory();
      final uri = Uri.parse(urlOrPath);
      String filename = uri.pathSegments.isNotEmpty
          ? uri.pathSegments.last
          : 'shared_media_${DateTime.now().millisecondsSinceEpoch}';
      // Clean query params from filename if any
      if (filename.contains('?')) {
        filename = filename.split('?').first;
      }
      if (filename.isEmpty) {
        filename = 'shared_media_${DateTime.now().millisecondsSinceEpoch}';
      }
      final savePath = '${tempDir.path}/$filename';
      final file = File(savePath);

      if (!await file.exists()) {
        await _dio.download(urlOrPath, savePath);
      }
      return file;
    } else {
      return File(urlOrPath);
    }
  }
}
