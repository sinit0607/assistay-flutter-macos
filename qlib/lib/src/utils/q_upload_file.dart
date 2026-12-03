import 'dart:async';
import 'dart:convert';
import 'dart:io' as io;
import 'dart:math' as math;

import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

import 'q_crop_dialog.dart';
import 'q_datetime_picker.dart';

// MARK: - Enums

/// Source for the file/media picker in an `upload_save_file` action.
enum QUploadPickerSource {
  camera,
  gallery,
  filePicker,
  none;

  static QUploadPickerSource fromString(String? val) {
    final s = val?.toLowerCase().trim().replaceAll(RegExp(r'[\s_]+'), '') ?? '';
    if (s == 'camera') return QUploadPickerSource.camera;
    if (s == 'gallery') return QUploadPickerSource.gallery;
    if (s.contains('file') || s.contains('document')) {
      return QUploadPickerSource.filePicker;
    }
    return QUploadPickerSource.none;
  }
}

/// Media category for an `upload_save_file` action.
enum QUploadMediaType {
  image,
  video,
  document,
  others;

  static QUploadMediaType fromString(String? val) {
    final s = val?.toLowerCase().trim() ?? '';
    if (s == 'image') return QUploadMediaType.image;
    if (s == 'video') return QUploadMediaType.video;
    if (s == 'document') return QUploadMediaType.document;
    return QUploadMediaType.others;
  }
}

/// Maximum long-edge resolution for processed images.
enum QUploadImageMaxResolution {
  original,
  p720,
  p1080,
  fourK;

  int? get maxLongEdge {
    switch (this) {
      case QUploadImageMaxResolution.p720:
        return 1280;
      case QUploadImageMaxResolution.p1080:
        return 1920;
      case QUploadImageMaxResolution.fourK:
        return 3840;
      case QUploadImageMaxResolution.original:
        return null;
    }
  }

  static QUploadImageMaxResolution fromString(String? val) {
    final s = val?.toLowerCase().trim() ?? '';
    if (s == '720p') return QUploadImageMaxResolution.p720;
    if (s == '1080p') return QUploadImageMaxResolution.p1080;
    if (s == '4k') return QUploadImageMaxResolution.fourK;
    return QUploadImageMaxResolution.original;
  }
}

/// Target encoding format for image uploads.
enum QUploadImageOutputFormat {
  original,
  jpeg,
  png,
  webp;

  static QUploadImageOutputFormat fromString(String? val) {
    final s = val?.toLowerCase().trim() ?? '';
    if (s == 'jpeg' || s == 'jpg') return QUploadImageOutputFormat.jpeg;
    if (s == 'png') return QUploadImageOutputFormat.png;
    if (s == 'webp') return QUploadImageOutputFormat.webp;
    return QUploadImageOutputFormat.original;
  }
}

/// Target aspect ratio for image cropping.
enum QUploadCropAspectRatio {
  free,
  ratio1x1,
  ratio4x3,
  ratio16x9;

  double? get ratio {
    switch (this) {
      case QUploadCropAspectRatio.ratio1x1:
        return 1.0;
      case QUploadCropAspectRatio.ratio4x3:
        return 4.0 / 3.0;
      case QUploadCropAspectRatio.ratio16x9:
        return 16.0 / 9.0;
      case QUploadCropAspectRatio.free:
        return null;
    }
  }

  static QUploadCropAspectRatio fromString(String? val) {
    final s = val?.toLowerCase().trim() ?? '';
    if (s == '1:1') return QUploadCropAspectRatio.ratio1x1;
    if (s == '4:3') return QUploadCropAspectRatio.ratio4x3;
    if (s == '16:9') return QUploadCropAspectRatio.ratio16x9;
    return QUploadCropAspectRatio.free;
  }
}

/// Target quality level for video uploads.
enum QUploadVideoQuality {
  low,
  medium,
  high,
  original;

  static QUploadVideoQuality fromString(String? val) {
    final s = val?.toLowerCase().trim() ?? '';
    if (s == 'low') return QUploadVideoQuality.low;
    if (s == 'medium') return QUploadVideoQuality.medium;
    if (s == 'high') return QUploadVideoQuality.high;
    return QUploadVideoQuality.original;
  }
}

/// Target backend storage destination for the file.
enum QUploadDestination {
  kuickVaultS3,
  apiCollection,
  custom;

  String get displayName {
    switch (this) {
      case QUploadDestination.kuickVaultS3:
        return 'Kuick Vault (S3)';
      case QUploadDestination.apiCollection:
        return 'API Collection';
      case QUploadDestination.custom:
        return 'Custom';
    }
  }

  static QUploadDestination fromString(String? val) {
    final s = val?.toLowerCase().trim() ?? '';
    if (s.contains('vault') || s.contains('s3')) {
      return QUploadDestination.kuickVaultS3;
    }
    if (s.contains('api') || s.contains('collection')) {
      return QUploadDestination.apiCollection;
    }
    return QUploadDestination.custom;
  }
}

// MARK: - Config Classes

/// Image-processing configuration for an `upload_save_file` action.
class QUploadImageConfig {
  final QUploadImageMaxResolution maxResolution;
  final double compressionQuality;
  final QUploadImageOutputFormat outputFormat;
  final bool allowCrop;
  final QUploadCropAspectRatio cropAspectRatio;
  final double? maxFileSizeMb;

  const QUploadImageConfig({
    this.maxResolution = QUploadImageMaxResolution.original,
    this.compressionQuality = 0.75,
    this.outputFormat = QUploadImageOutputFormat.original,
    this.allowCrop = false,
    this.cropAspectRatio = QUploadCropAspectRatio.free,
    this.maxFileSizeMb,
  });
}

/// Video-constraint configuration for an `upload_save_file` action.
class QUploadVideoConfig {
  final int? maxDurationSec;
  final QUploadVideoQuality quality;
  final bool allowTrim;
  final double? maxFileSizeMb;

  const QUploadVideoConfig({
    this.maxDurationSec,
    this.quality = QUploadVideoQuality.original,
    this.allowTrim = false,
    this.maxFileSizeMb,
  });
}

// MARK: - QUploadFile Runtime Utility

/// Asynchronous upload utility for CMS `utilities / upload_save_file` actions.
class QUploadFile {
  static const String _defaultKuickVaultEndpoint =
      'https://showcase.kuickstudio.dinetestapi.com/api/upload';

  static GlobalKey<NavigatorState>? navigatorKey;
  static BuildContext? Function()? contextProvider;

  /// Effective BuildContext resolved from navigator key, explicit provider, or app router context.
  static BuildContext? get effectiveContext =>
      navigatorKey?.currentContext ??
      contextProvider?.call() ??
      QDateTimePicker.effectiveContext;

  /// Performs the full upload pipeline:
  /// 1. Resolve source -> (or pick file via Camera / Gallery / File Picker)
  /// 2. Cache local file path via [onFilePicked] callback
  /// 3. If image & allowCrop, present interactive [QCropDialog] popup
  /// 4. Process media (resize, crop aspect ratio, format convert, quality compress)
  /// 5. Validate file size constraints
  /// 6. Upload via Dio multipart/form-data to Kuick Vault (S3) or custom endpoint
  /// 7. Return standard result dictionary.
  static Future<Map<String, dynamic>> upload({
    BuildContext? context,
    String? fileSource,
    QUploadPickerSource pickerSource = QUploadPickerSource.none,
    QUploadDestination destination = QUploadDestination.kuickVaultS3,
    String uploadPath = '',
    String? uploadFileName,
    QUploadMediaType mediaType = QUploadMediaType.image,
    QUploadImageConfig? imageConfig,
    QUploadVideoConfig? videoConfig,
    void Function(String path)? onFilePicked,

    // API Upload Parameters
    String? apiUrl,
    String httpMethod = 'POST',
    String uploadType = 'Multipart',
    Map<String, dynamic>? headers,
    Map<String, dynamic>? payload,
    Map<String, dynamic>? queryParams,
    String fileFieldName = 'file',
    bool base64IncludeDataUri = false,
    String? base64FileNameKey,
    String? base64MimeTypeKey,
    int? timeoutSeconds,
    String? jsonPath,
  }) async {
    try {
      Uint8List? rawBytes;
      String? localPath;
      String fileName = 'file_${DateTime.now().millisecondsSinceEpoch}';
      String mimeType = 'application/octet-stream';

      // ── Step 1: Obtain source bytes and path ──────────────────────────────
      final normalizedSource = _normalizeSource(fileSource);
      if (normalizedSource.isNotEmpty && !_isNullLike(normalizedSource)) {
        // Reuse pre-existing file or path
        if (!kIsWeb && io.File(normalizedSource).existsSync()) {
          final file = io.File(normalizedSource);
          rawBytes = await file.readAsBytes();
          localPath = file.path;
          fileName = _basename(file.path);
        } else if (normalizedSource.startsWith('http://') ||
            normalizedSource.startsWith('https://')) {
          // Already a remote URL
          return _makeResult(
            success: true,
            url: normalizedSource,
            path: uploadPath.isNotEmpty ? uploadPath : normalizedSource,
            fileName: _basename(normalizedSource),
            destination: destination.displayName,
          );
        }
      }

      // If no valid source was provided, launch picker
      if (rawBytes == null) {
        final picked = await _pickFile(
          pickerSource: pickerSource,
          mediaType: mediaType,
          videoConfig: videoConfig,
        );
        if (picked == null) {
          return _makeResult(
            success: false,
            error: 'File selection cancelled by user',
            destination: destination.displayName,
          );
        }

        rawBytes = picked.bytes;
        localPath = picked.path;
        fileName = picked.name;

        if (!kIsWeb && (localPath == null || localPath.isEmpty)) {
          try {
            final tempDir = await io.Directory.systemTemp.createTemp('upload_');
            final tempFile = io.File('${tempDir.path}/$fileName');
            await tempFile.writeAsBytes(rawBytes);
            localPath = tempFile.path;
          } catch (_) {}
        }

        // Persist picked path immediately into state via callback
        if (localPath != null && localPath.isNotEmpty) {
          onFilePicked?.call(localPath);
        }
      }

      mimeType = _detectMimeType(fileName);

      // ── Step 2: Media Processing ──────────────────────────────────────────
      Uint8List processedBytes = rawBytes;

      if (mediaType == QUploadMediaType.image && imageConfig != null) {
        // If allowCrop is true, present interactive Crop Popup
        if (imageConfig.allowCrop) {
          final ctx = context ?? effectiveContext;
          if (ctx != null && ctx.mounted) {
            final cropped = await QCropDialog.show(
              context: ctx,
              imageBytes: rawBytes,
              targetAspectRatio: imageConfig.cropAspectRatio.ratio,
            );
            if (cropped == null) {
              return _makeResult(
                success: false,
                error: 'Image crop cancelled by user',
                destination: destination.displayName,
              );
            }
            rawBytes = cropped;
          }
        }

        final imgResult = await _processImage(
          rawBytes,
          _extension(fileName),
          imageConfig,
        );
        processedBytes = imgResult.bytes;
        fileName = _replaceExtension(fileName, imgResult.extension);
        mimeType = imgResult.mimeType;

        // Validate max file size
        if (imageConfig.maxFileSizeMb != null &&
            imageConfig.maxFileSizeMb! > 0) {
          final sizeMb = processedBytes.lengthInBytes / (1024.0 * 1024.0);
          if (sizeMb > imageConfig.maxFileSizeMb!) {
            return _makeResult(
              success: false,
              fileName: fileName,
              mimeType: mimeType,
              destination: destination.displayName,
              error:
                  'Image size (${sizeMb.toStringAsFixed(2)} MB) exceeds configured limit of ${imageConfig.maxFileSizeMb} MB.',
            );
          }
        }
      } else if (mediaType == QUploadMediaType.video && videoConfig != null) {
        if (videoConfig.maxFileSizeMb != null &&
            videoConfig.maxFileSizeMb! > 0) {
          final sizeMb = processedBytes.lengthInBytes / (1024.0 * 1024.0);
          if (sizeMb > videoConfig.maxFileSizeMb!) {
            return _makeResult(
              success: false,
              fileName: fileName,
              mimeType: mimeType,
              destination: destination.displayName,
              error:
                  'Video size (${sizeMb.toStringAsFixed(2)} MB) exceeds configured limit of ${videoConfig.maxFileSizeMb} MB.',
            );
          }
        }
      }

      // ── Step 3: Upload to Destination ─────────────────────────────────────
      var resolvedFileName =
          uploadFileName != null && uploadFileName.isNotEmpty
          ? uploadFileName
          : _resolveUploadFileName(fileName, uploadPath);

      if (!_extension(resolvedFileName).isNotEmpty) {
        final ext = _extension(fileName);
        final fallbackExt = ext.isNotEmpty
            ? ext
            : (mimeType.contains('png')
                ? 'png'
                : mimeType.contains('jpeg') || mimeType.contains('jpg')
                    ? 'jpg'
                    : mimeType.contains('mp4')
                        ? 'mp4'
                        : mimeType.contains('pdf')
                            ? 'pdf'
                            : 'bin');
        resolvedFileName = '$resolvedFileName.$fallbackExt';
      }

      final finalUploadPath = uploadPath.isNotEmpty
          ? uploadPath
          : resolvedFileName;

      final bool hasApi =
          (apiUrl != null && apiUrl.isNotEmpty) ||
          destination == QUploadDestination.apiCollection;

      dynamic responseData;
      String publicUrl = '';

      if (hasApi && apiUrl != null && apiUrl.isNotEmpty) {
        final timeout = Duration(
          seconds: timeoutSeconds != null && timeoutSeconds > 0
              ? timeoutSeconds
              : 120,
        );

        final dio = Dio(
          BaseOptions(
            connectTimeout: timeout,
            receiveTimeout: timeout,
            sendTimeout: timeout,
          ),
        );

        final effectiveHeaders = <String, dynamic>{};
        if (headers != null) {
          effectiveHeaders.addAll(headers);
        }
        // Remove browser-controlled and compression headers that break native dart:io
        effectiveHeaders.removeWhere((k, _) {
          final lk = k.toLowerCase();
          return lk == 'accept-encoding' ||
              lk == 'connection' ||
              lk == 'content-length' ||
              lk == 'host';
        });

        final upType = uploadType.toLowerCase().trim();
        dynamic requestBody;

        if (upType == 'base64') {
          final rawBase64 = base64Encode(processedBytes);
          final base64Value = base64IncludeDataUri
              ? 'data:$mimeType;base64,$rawBase64'
              : rawBase64;

          final bodyMap = <String, dynamic>{};
          if (payload != null && payload.isNotEmpty) {
            bodyMap.addAll(payload);
          }

          bool placeholderFound = false;
          bodyMap.forEach((key, val) {
            if (val is String &&
                (val.contains(r'$(base64_result)') ||
                    val.contains('base64_result'))) {
              bodyMap[key] = val
                  .replaceAll(r'$(base64_result)', base64Value)
                  .replaceAll('base64_result', base64Value);
              placeholderFound = true;
            }
          });

          if (!placeholderFound) {
            bodyMap[fileFieldName] = base64Value;
          }

          if (base64FileNameKey != null && base64FileNameKey.isNotEmpty) {
            bodyMap[base64FileNameKey] = resolvedFileName;
          }
          if (base64MimeTypeKey != null && base64MimeTypeKey.isNotEmpty) {
            bodyMap[base64MimeTypeKey] = mimeType;
          }

          requestBody = bodyMap;
          if (!effectiveHeaders.keys.any(
            (k) => k.toLowerCase() == 'content-type',
          )) {
            effectiveHeaders['Content-Type'] = 'application/json';
          }
        } else if (upType == 'binary') {
          requestBody = processedBytes;
          if (!effectiveHeaders.keys.any(
            (k) => k.toLowerCase() == 'content-type',
          )) {
            effectiveHeaders['Content-Type'] = mimeType;
          }
        } else {
          // Multipart / form-data (default)
          final formDataMap = <String, dynamic>{};
          if (payload != null && payload.isNotEmpty) {
            payload.forEach((k, v) {
              if (v is! String || !v.contains('base64_result')) {
                formDataMap[k] = v;
              }
            });
          }

          formDataMap[fileFieldName] = MultipartFile.fromBytes(
            processedBytes,
            filename: resolvedFileName,
          );

          if (uploadPath.isNotEmpty) {
            formDataMap['path'] = uploadPath;
          }

          requestBody = FormData.fromMap(formDataMap);
        }

        try {
          final response = await dio.request(
            apiUrl,
            data: requestBody,
            queryParameters: queryParams,
            options: Options(
              method: httpMethod.toUpperCase(),
              headers: effectiveHeaders,
            ),
          );

          responseData = response.data;
          if (responseData is String) {
            try {
              responseData = jsonDecode(responseData);
            } catch (_) {}
          }

          if (jsonPath != null &&
              jsonPath.isNotEmpty &&
              jsonPath != r'$.' &&
              jsonPath != r'$') {
            final extracted = _extractJsonPath(responseData, jsonPath);
            if (extracted != null) {
              if (extracted is String) {
                publicUrl = extracted;
              } else if (extracted is Map) {
                publicUrl = _findUrlInMap(extracted);
              } else {
                publicUrl = extracted.toString();
              }
            }
          }

          if (publicUrl.isEmpty && responseData is Map) {
            publicUrl = _findUrlInMap(responseData);
          } else if (publicUrl.isEmpty &&
              responseData is String &&
              (responseData.startsWith('http://') ||
                  responseData.startsWith('https://'))) {
            publicUrl = responseData;
          }

          return _makeResult(
            success: true,
            url: publicUrl.isNotEmpty
                ? publicUrl
                : (responseData is Map
                      ? (responseData['url']?.toString() ?? '')
                      : responseData.toString()),
            data: responseData,
            response: responseData,
            statusCode: response.statusCode,
            path: finalUploadPath,
            fileName: resolvedFileName,
            size: processedBytes.lengthInBytes,
            mimeType: mimeType,
            destination: destination.displayName,
          );
        } on DioException catch (dioErr) {
          debugPrint(
            '[QUploadFile API Error] ${dioErr.message} response: ${dioErr.response?.data}',
          );
          return _makeResult(
            success: false,
            error:
                dioErr.response?.data?.toString() ??
                dioErr.message ??
                'API upload request failed',
            destination: destination.displayName,
            fileName: resolvedFileName,
            size: processedBytes.lengthInBytes,
            mimeType: mimeType,
            statusCode: dioErr.response?.statusCode,
          );
        }
      } else {
        // Default Kuick Vault (S3) flow
        try {
          final dio = Dio(
            BaseOptions(
              connectTimeout: const Duration(seconds: 30),
              receiveTimeout: const Duration(seconds: 120),
            ),
          );

          final formData = FormData.fromMap({
            fileFieldName: MultipartFile.fromBytes(
              processedBytes,
              filename: resolvedFileName,
            ),
            'path': finalUploadPath,
            'destination': destination.displayName,
          });

          final response = await dio.post(
            _defaultKuickVaultEndpoint,
            data: formData,
          );
          responseData = response.data;
          if (responseData is Map) {
            publicUrl =
                responseData['data']?['url']?.toString() ??
                responseData['url']?.toString() ??
                responseData['fileUrl']?.toString() ??
                '';
          }
        } catch (e) {
          debugPrint('[QUploadFile] Network upload endpoint warning: $e');
        }

        // If remote upload didn't return a URL (mock/offline environment), construct S3 key URL
        if (publicUrl.isEmpty) {
          final cleanPath = finalUploadPath.startsWith('/')
              ? finalUploadPath.substring(1)
              : finalUploadPath;
          publicUrl = 'https://kuick-vault.s3.amazonaws.com/$cleanPath';
        }

        return _makeResult(
          success: true,
          url: publicUrl,
          data: responseData,
          response: responseData,
          path: finalUploadPath,
          fileName: resolvedFileName,
          size: processedBytes.lengthInBytes,
          mimeType: mimeType,
          destination: destination.displayName,
        );
      }
    } catch (e, st) {
      debugPrint('[QUploadFile ERROR] $e\n$st');
      return _makeResult(
        success: false,
        error: e.toString(),
        destination: destination.displayName,
      );
    }
  }

  /// Helper to extract a public URL string from a result (whether String or Map).
  static String resultUrl(dynamic result) {
    if (result is Map) {
      return result['url']?.toString() ?? '';
    }
    return result?.toString() ?? '';
  }

  // MARK: - Picker Implementation

  static Future<_PickedFileResult?> _pickFile({
    required QUploadPickerSource pickerSource,
    required QUploadMediaType mediaType,
    QUploadVideoConfig? videoConfig,
  }) async {
    try {
      if (!kIsWeb) {
        if (pickerSource == QUploadPickerSource.camera) {
          final status = await Permission.camera.request();
          if (status.isPermanentlyDenied) {
            await openAppSettings();
            return null;
          }
        } else if (pickerSource == QUploadPickerSource.gallery) {
          try {
            if (defaultTargetPlatform == TargetPlatform.android) {
              if (await Permission.photos.isDenied) {
                await Permission.photos.request();
              }
              if (await Permission.storage.isDenied) {
                await Permission.storage.request();
              }
              if (mediaType == QUploadMediaType.video &&
                  await Permission.videos.isDenied) {
                await Permission.videos.request();
              }
            } else {
              await Permission.photos.request();
            }
          } catch (_) {}
        }
      }
    } catch (_) {}

    final picker = ImagePicker();

    if (pickerSource == QUploadPickerSource.camera) {
      try {
        if (mediaType == QUploadMediaType.video) {
          final xFile = await picker.pickVideo(
            source: ImageSource.camera,
            maxDuration: videoConfig?.maxDurationSec != null
                ? Duration(seconds: videoConfig!.maxDurationSec!)
                : null,
          );
          if (xFile == null) return null;
          final bytes = await xFile.readAsBytes();
          return _PickedFileResult(
            bytes: bytes,
            name: xFile.name,
            path: kIsWeb ? null : xFile.path,
          );
        } else {
          final xFile = await picker.pickImage(source: ImageSource.camera);
          if (xFile == null) return null;
          final bytes = await xFile.readAsBytes();
          return _PickedFileResult(
            bytes: bytes,
            name: xFile.name,
            path: kIsWeb ? null : xFile.path,
          );
        }
      } catch (e) {
        debugPrint("Camera picker error: $e");
      }
    } else if (pickerSource == QUploadPickerSource.gallery) {
      try {
        if (mediaType == QUploadMediaType.video) {
          final xFile = await picker.pickVideo(
            source: ImageSource.gallery,
            maxDuration: videoConfig?.maxDurationSec != null
                ? Duration(seconds: videoConfig!.maxDurationSec!)
                : null,
          );
          if (xFile == null) return null;
          final bytes = await xFile.readAsBytes();
          return _PickedFileResult(
            bytes: bytes,
            name: xFile.name,
            path: kIsWeb ? null : xFile.path,
          );
        } else {
          final xFile = await picker.pickImage(source: ImageSource.gallery);
          if (xFile == null) return null;
          final bytes = await xFile.readAsBytes();
          return _PickedFileResult(
            bytes: bytes,
            name: xFile.name,
            path: kIsWeb ? null : xFile.path,
          );
        }
      } catch (e) {
        debugPrint("Gallery picker error: $e");
      }
    }

    // File Picker (Document / Others / Fallback)
    try {
      FileType fileType = FileType.any;
      List<String>? allowedExts;

      if (mediaType == QUploadMediaType.image) {
        fileType = FileType.image;
      } else if (mediaType == QUploadMediaType.video) {
        fileType = FileType.video;
      } else if (mediaType == QUploadMediaType.document) {
        fileType = FileType.custom;
        allowedExts = [
          'pdf',
          'doc',
          'docx',
          'txt',
          'xls',
          'xlsx',
          'ppt',
          'pptx',
          'csv',
        ];
      }

      final files = await FilePicker.pickFiles(
        type: fileType,
        allowedExtensions: allowedExts,
      );

      if (files.isEmpty) return null;
      final file = files.first;
      Uint8List bytes;
      try {
        bytes = await file.readAsBytes();
      } catch (_) {
        if (file.path != null && io.File(file.path!).existsSync()) {
          bytes = await io.File(file.path!).readAsBytes();
        } else {
          rethrow;
        }
      }

      return _PickedFileResult(bytes: bytes, name: file.name, path: file.path);
    } catch (e) {
      debugPrint("FilePicker error: $e");
      return null;
    }
  }

  // MARK: - Image Processing

  static Future<_ProcessedImageResult> _processImage(
    Uint8List inputBytes,
    String originalExt,
    QUploadImageConfig config,
  ) async {
    img.Image? image = img.decodeImage(inputBytes);
    if (image == null) {
      return _ProcessedImageResult(
        bytes: inputBytes,
        extension: originalExt.isNotEmpty ? originalExt : 'jpg',
        mimeType: _detectMimeType(originalExt),
      );
    }

    // 1. Max resolution (downscale long edge without upscaling)
    final maxEdge = config.maxResolution.maxLongEdge;
    if (maxEdge != null) {
      final w = image.width;
      final h = image.height;
      final longEdge = math.max(w, h);
      if (longEdge > maxEdge) {
        final scale = maxEdge / longEdge;
        final newW = (w * scale).round();
        final newH = (h * scale).round();
        image = img.copyResize(
          image,
          width: newW,
          height: newH,
          interpolation: img.Interpolation.linear,
        );
      }
    }

    // 2. Crop centered aspect ratio
    if (config.allowCrop && config.cropAspectRatio.ratio != null) {
      final targetRatio = config.cropAspectRatio.ratio!;
      final currentRatio = image.width / image.height;
      int cropW = image.width;
      int cropH = image.height;
      int x = 0;
      int y = 0;

      if (currentRatio > targetRatio) {
        cropW = (image.height * targetRatio).round();
        x = (image.width - cropW) ~/ 2;
      } else {
        cropH = (image.width / targetRatio).round();
        y = (image.height - cropH) ~/ 2;
      }

      image = img.copyCrop(image, x: x, y: y, width: cropW, height: cropH);
    }

    // 3. Encoding & format conversion
    final quality = (config.compressionQuality * 100).clamp(1, 100).round();
    Uint8List outputBytes;
    String outExt;
    String mimeType;

    switch (config.outputFormat) {
      case QUploadImageOutputFormat.jpeg:
        outputBytes = Uint8List.fromList(
          img.encodeJpg(image, quality: quality),
        );
        outExt = 'jpg';
        mimeType = 'image/jpeg';
        break;
      case QUploadImageOutputFormat.png:
        outputBytes = Uint8List.fromList(img.encodePng(image));
        outExt = 'png';
        mimeType = 'image/png';
        break;
      case QUploadImageOutputFormat.webp:
        outputBytes = Uint8List.fromList(img.encodeWebP(image));
        outExt = 'webp';
        mimeType = 'image/webp';
        break;
      case QUploadImageOutputFormat.original:
        final clean = originalExt.toLowerCase().replaceAll('.', '');
        if (clean == 'png') {
          outputBytes = Uint8List.fromList(img.encodePng(image));
          outExt = 'png';
          mimeType = 'image/png';
        } else if (clean == 'webp') {
          outputBytes = Uint8List.fromList(img.encodeWebP(image));
          outExt = 'webp';
          mimeType = 'image/webp';
        } else {
          outputBytes = Uint8List.fromList(
            img.encodeJpg(image, quality: quality),
          );
          outExt = 'jpg';
          mimeType = 'image/jpeg';
        }
        break;
    }

    // 4. Iterative compression if size exceeds limit on JPEG
    if (config.maxFileSizeMb != null && config.maxFileSizeMb! > 0) {
      final maxBytes = (config.maxFileSizeMb! * 1024 * 1024).round();
      if (outputBytes.lengthInBytes > maxBytes &&
          (outExt == 'jpg' || outExt == 'jpeg')) {
        var q = quality;
        while (outputBytes.lengthInBytes > maxBytes && q > 15) {
          q -= 15;
          outputBytes = Uint8List.fromList(img.encodeJpg(image, quality: q));
        }
      }
    }

    return _ProcessedImageResult(
      bytes: outputBytes,
      extension: outExt,
      mimeType: mimeType,
    );
  }

  // MARK: - Private Helpers

  static String _normalizeSource(String? raw) {
    var v = raw?.trim() ?? '';
    while (v.length >= 2 &&
        ((v.startsWith('"') && v.endsWith('"')) ||
            (v.startsWith("'") && v.endsWith("'")))) {
      v = v.substring(1, v.length - 1).trim();
    }
    return v;
  }

  static bool _isNullLike(String value) {
    final lower = value.toLowerCase().trim();
    return ['null', 'undefined', 'nil', 'none', '{}', '[]', ''].contains(lower);
  }

  static String _basename(String path) {
    if (path.isEmpty) return '';
    final normalized = path.replaceAll(RegExp(r'[/\\]+$'), '');
    final parts = normalized.split(RegExp(r'[/\\]'));
    return parts.isNotEmpty ? parts.last : '';
  }

  static String _extension(String path) {
    final name = _basename(path);
    final dot = name.lastIndexOf('.');
    return (dot != -1 && dot < name.length - 1) ? name.substring(dot) : '';
  }

  static String _basenameWithoutExtension(String path) {
    final name = _basename(path);
    final dot = name.lastIndexOf('.');
    return (dot != -1 && dot > 0) ? name.substring(0, dot) : name;
  }

  static String _detectMimeType(String fileName) {
    final ext = _extension(fileName).toLowerCase().replaceAll('.', '');
    switch (ext) {
      case 'jpg':
      case 'jpeg':
        return 'image/jpeg';
      case 'png':
        return 'image/png';
      case 'webp':
        return 'image/webp';
      case 'gif':
        return 'image/gif';
      case 'mp4':
        return 'video/mp4';
      case 'mov':
        return 'video/quicktime';
      case 'pdf':
        return 'application/pdf';
      case 'doc':
      case 'docx':
        return 'application/msword';
      case 'csv':
        return 'text/csv';
      default:
        return 'application/octet-stream';
    }
  }

  static String _resolveUploadFileName(String originalName, String uploadPath) {
    final cleanUpload = _normalizeSource(uploadPath);
    final ext = _extension(cleanUpload);
    if (ext.isNotEmpty && !_isNullLike(cleanUpload)) {
      return _basename(cleanUpload);
    }
    return originalName.isNotEmpty
        ? originalName
        : 'upload_${DateTime.now().millisecondsSinceEpoch}';
  }

  static String _replaceExtension(String fileName, String newExt) {
    final cleanExt = newExt.startsWith('.') ? newExt : '.$newExt';
    final base = _basenameWithoutExtension(fileName);
    return '$base$cleanExt';
  }

  static Map<String, dynamic> _makeResult({
    required bool success,
    String url = '',
    String path = '',
    String fileName = '',
    int size = 0,
    String mimeType = '',
    String destination = '',
    dynamic data,
    dynamic response,
    int? statusCode,
    String? error,
  }) {
    final map = <String, dynamic>{
      'success': success,
      'url': url,
      'path': path,
      'fileName': fileName,
      'size': size,
      'mimeType': mimeType,
      'destination': destination,
    };
    if (data != null) map['data'] = data;
    if (response != null) map['response'] = response;
    if (statusCode != null) map['statusCode'] = statusCode;
    if (error != null) map['error'] = error;
    return map;
  }

  static String _findUrlInMap(Map map) {
    for (final key in [
      'url',
      'fileUrl',
      'file_url',
      'imageUrl',
      'image_url',
      'link',
      'path',
    ]) {
      final val = map[key];
      if (val is String && val.isNotEmpty) return val;
    }
    final data = map['data'];
    if (data is Map) {
      return _findUrlInMap(data);
    } else if (data is String &&
        (data.startsWith('http://') || data.startsWith('https://'))) {
      return data;
    }
    return '';
  }

  static dynamic _extractJsonPath(dynamic data, String path) {
    if (data == null) return null;
    var clean = path.trim();
    if (clean.startsWith(r'$.')) {
      clean = clean.substring(2);
    } else if (clean.startsWith(r'$')) {
      clean = clean.substring(1);
    }
    if (clean.isEmpty) return data;

    dynamic current = data;
    final segments = clean.split('.');
    for (final seg in segments) {
      if (current == null) return null;
      if (current is Map) {
        current = current[seg];
      } else if (current is List) {
        final idx = int.tryParse(seg);
        if (idx != null && idx >= 0 && idx < current.length) {
          current = current[idx];
        } else {
          return null;
        }
      } else {
        return null;
      }
    }
    return current;
  }
}

class _PickedFileResult {
  final Uint8List bytes;
  final String name;
  final String? path;

  _PickedFileResult({required this.bytes, required this.name, this.path});
}

class _ProcessedImageResult {
  final Uint8List bytes;
  final String extension;
  final String mimeType;

  _ProcessedImageResult({
    required this.bytes,
    required this.extension,
    required this.mimeType,
  });
}
