import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Controller interface representing an active QVideo / CustomVideoPlayer on screen.
abstract class QVideoController {
  void play();
  void pause();
  void stop();
  void restart();
  void mute();
  void unmute();
  void setVolume(dynamic volume);
  void setPlaybackSpeed(double speed);
  void seekTo(double seconds);
  void seekForward(double seconds);
  void seekBackward(double seconds);
  void toggleFullscreen();

  int getVolume();
  int getDuration();
  int getPosition();
  bool isPlaying();
  bool isMuted();
  double getPlaybackSpeed();
}

/// Pending action record for actions triggered before the video player mounts.
class _PendingVideoAction {
  final String subtype;
  final Map<String, dynamic> params;
  _PendingVideoAction(this.subtype, this.params);
}

/// Global registry for QVideoController instances keyed by widgetId.
class QVideoControllerRegistry {
  QVideoControllerRegistry._();
  static final QVideoControllerRegistry instance = QVideoControllerRegistry._();

  final Map<String, QVideoController> _controllers = {};
  final Map<String, List<_PendingVideoAction>> _pendingActions = {};

  void register(String widgetId, QVideoController controller) {
    final cleanId = widgetId.trim();
    if (cleanId.isEmpty) return;

    _controllers[cleanId] = controller;

    // Flush any pending actions queued before this widget mounted
    if (_pendingActions.containsKey(cleanId)) {
      final pendingList = _pendingActions.remove(cleanId) ?? [];
      for (final action in pendingList) {
        execute(cleanId, action.subtype, action.params);
      }
    }
  }

  void unregister(String widgetId, QVideoController controller) {
    final cleanId = widgetId.trim();
    if (_controllers[cleanId] == controller) {
      _controllers.remove(cleanId);
    }
  }

  QVideoController? get(String widgetId) {
    final cleanId = widgetId.trim();
    if (cleanId.isNotEmpty && _controllers.containsKey(cleanId)) {
      return _controllers[cleanId];
    }
    // Fallback: If no ID or only 1 video is mounted
    if (cleanId.isEmpty && _controllers.isNotEmpty) {
      return _controllers.values.first;
    }
    if (_controllers.length == 1) {
      return _controllers.values.first;
    }
    return null;
  }

  int getVolume(String widgetId) => get(widgetId)?.getVolume() ?? 100;
  int getDuration(String widgetId) => get(widgetId)?.getDuration() ?? 0;
  int getPosition(String widgetId) => get(widgetId)?.getPosition() ?? 0;
  bool isPlaying(String widgetId) => get(widgetId)?.isPlaying() ?? false;
  bool isMuted(String widgetId) => get(widgetId)?.isMuted() ?? false;
  double getPlaybackSpeed(String widgetId) => get(widgetId)?.getPlaybackSpeed() ?? 1.0;

  void execute(String widgetId, String subtype, [Map<String, dynamic> params = const {}]) {
    final cleanId = widgetId.trim();
    final controller = get(cleanId);

    if (controller == null) {
      if (cleanId.isNotEmpty) {
        _pendingActions.putIfAbsent(cleanId, () => []).add(_PendingVideoAction(subtype, params));
      }
      return;
    }

    switch (subtype) {
      case "play":
        controller.play();
        break;

      case "pause":
        controller.pause();
        break;

      case "stop":
        controller.stop();
        break;

      case "restart":
        controller.restart();
        break;

      case "mute":
        controller.mute();
        break;

      case "unmute":
        controller.unmute();
        break;

      case "setVolume":
        final rawVolume = params["volume"] ?? params["val"] ?? params["value"];
        if (rawVolume != null) {
          controller.setVolume(rawVolume);
        }
        break;

      case "setPlaybackSpeed":
        final rawSpeed = params["speed"] ?? params["playbackSpeed"] ?? params["value"];
        if (rawSpeed != null) {
          final speed = double.tryParse(rawSpeed.toString()) ?? 1.0;
          controller.setPlaybackSpeed(speed);
        }
        break;

      case "seekTo":
        final rawPos = params["position"] ?? params["seconds"] ?? params["val"] ?? params["value"];
        if (rawPos != null) {
          final sec = double.tryParse(rawPos.toString()) ?? 0.0;
          controller.seekTo(sec);
        }
        break;

      case "seekForward":
        final rawSec = params["seconds"] ?? params["val"] ?? params["value"];
        final sec = double.tryParse(rawSec?.toString() ?? "10") ?? 10.0;
        controller.seekForward(sec);
        break;

      case "seekBackward":
        final rawSec = params["seconds"] ?? params["val"] ?? params["value"];
        final sec = double.tryParse(rawSec?.toString() ?? "10") ?? 10.0;
        controller.seekBackward(sec);
        break;

      case "fullscreen":
        controller.toggleFullscreen();
        break;

      default:
        debugPrint("[QVideoControllerRegistry] Unhandled video subtype: $subtype");
    }
  }
}

/// Static helper facade for video widget control matching SliderUtils / GalleryUtils / MapUtils.
class VideoUtils {
  static void execute(String widgetId, String subtype, [Map<String, dynamic> params = const {}]) {
    QVideoControllerRegistry.instance.execute(widgetId, subtype, params);
  }

  static int getVolume(String widgetId) => QVideoControllerRegistry.instance.getVolume(widgetId);
  static int getDuration(String widgetId) => QVideoControllerRegistry.instance.getDuration(widgetId);
  static int getPosition(String widgetId) => QVideoControllerRegistry.instance.getPosition(widgetId);
  static bool isPlaying(String widgetId) => QVideoControllerRegistry.instance.isPlaying(widgetId);
  static bool isMuted(String widgetId) => QVideoControllerRegistry.instance.isMuted(widgetId);
  static double getPlaybackSpeed(String widgetId) => QVideoControllerRegistry.instance.getPlaybackSpeed(widgetId);
}
