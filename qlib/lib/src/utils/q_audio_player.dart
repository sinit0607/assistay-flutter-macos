import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:audioplayers/audioplayers.dart';

/// Audio player utility matching the CMS `play_audio` action.
///
/// Supports:
/// - `action`: "Start" | "Stop"
/// - `id`: unique player instance identifier
/// - `url`: audio source URL (HTTP/HTTPS, asset, local file)
/// - `repeat`: boolean
/// - `repeatMode`: "Continue" (loop) | "Repeat Count"
/// - `repeatCount`: number of repeat loops
class QAudioController {
  static final QAudioController shared = QAudioController._();
  QAudioController._();

  final Map<String, AudioPlayer> _players = {};

  Future<void> perform({
    required String action,
    required String id,
    String? url,
    bool repeat = false,
    String? repeatMode,
    int? repeatCount,
  }) async {
    final act = action.trim().toLowerCase();
    if (act == 'stop') {
      final player = _players.remove(id);
      if (player != null) {
        try {
          await player.stop();
          await player.dispose();
        } catch (e) {
          debugPrint('[QAudioController] Error stopping audio $id: $e');
        }
      }
      return;
    }

    if (act == 'start') {
      if (url == null || url.trim().isEmpty) return;

      // Stop existing instance for this id if already playing
      final oldPlayer = _players.remove(id);
      if (oldPlayer != null) {
        try {
          await oldPlayer.stop();
          await oldPlayer.dispose();
        } catch (_) {}
      }

      try {
        final player = AudioPlayer();
        _players[id] = player;

        if (repeat) {
          if (repeatMode?.toLowerCase() == 'repeat count' &&
              repeatCount != null &&
              repeatCount > 0) {
            int remaining = repeatCount;
            player.onPlayerComplete.listen((_) async {
              if (remaining > 0) {
                remaining--;
                await player.seek(Duration.zero);
                await player.resume();
              } else {
                _players.remove(id);
                await player.dispose();
              }
            });
          } else {
            await player.setReleaseMode(ReleaseMode.loop);
          }
        } else {
          player.onPlayerComplete.listen((_) async {
            _players.remove(id);
            await player.dispose();
          });
        }

        final cleanUrl = url.trim();
        Source source;
        if (cleanUrl.startsWith('http://') || cleanUrl.startsWith('https://')) {
          source = UrlSource(cleanUrl);
        } else if (cleanUrl.startsWith('asset://')) {
          source = AssetSource(cleanUrl.replaceFirst('asset://', ''));
        } else if (cleanUrl.startsWith('assets/')) {
          source = AssetSource(cleanUrl.replaceFirst('assets/', ''));
        } else {
          source = DeviceFileSource(cleanUrl);
        }

        await player.play(source);
      } catch (e) {
        debugPrint('[QAudioController] Error starting audio $id: $e');
      }
    }
  }

  Future<void> stopAll() async {
    for (final player in _players.values) {
      try {
        await player.stop();
        await player.dispose();
      } catch (_) {}
    }
    _players.clear();
  }
}

