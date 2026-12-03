import 'package:flutter/services.dart';
import 'package:vibration/vibration.dart';
import 'dart:io';

class QHapticFeedback {
  /// Triggers a haptic feedback or vibration.
  ///
  /// [type] corresponds to iOS/standard types: light_impact, medium_impact, heavy_impact,
  /// success_notification, warning_notification, error_notification, selection_changed, etc.
  ///
  /// [duration] is the vibration duration in milliseconds (mainly Android).
  /// [pattern] is a comma-separated string of timings (e.g. "50,100,50,200").
  /// [amplitude] is the vibration intensity (1-255).
  /// [respectSystemSetting] whether to respect the system haptic setting.
  static Future<void> trigger({
    String? type,
    int? duration,
    String? pattern,
    int? amplitude,
    bool respectSystemSetting = true,
  }) async {
    // If the device has custom vibrator (Android), check capabilities
    bool? hasCustomVibratorSupport = await Vibration.hasCustomVibrationsSupport();
    bool hasVibrator = (await Vibration.hasVibrator()) ?? false;

    if (!hasVibrator) return;

    // If on Android, try custom pattern and duration first
    if (Platform.isAndroid) {
      // 1. Custom pattern
      if (pattern != null && pattern.isNotEmpty) {
        try {
          final List<int> p = pattern.split(',').map((e) => int.parse(e.trim())).toList();
          if (p.isNotEmpty) {
            await Vibration.vibrate(
              pattern: p,
              intensities: amplitude != null ? List.filled(p.length, amplitude) : [],
            );
            return;
          }
        } catch (e) {
          // Fall through
        }
      }

      // 2. Custom duration & amplitude
      if (duration != null && duration > 0) {
        if (hasCustomVibratorSupport == true) {
          await Vibration.vibrate(
            duration: duration,
            amplitude: amplitude ?? -1,
          );
        } else {
          await Vibration.vibrate(duration: duration);
        }
        return;
      }
    }

    // 3. Fallback to standard HapticFeedback if it's one of the built-in types
    if (type != null && type.isNotEmpty) {
      final t = type.toLowerCase();
      if (t == 'light_impact' || t == 'light impact') {
        await HapticFeedback.lightImpact();
        return;
      } else if (t == 'medium_impact' || t == 'medium impact') {
        await HapticFeedback.mediumImpact();
        return;
      } else if (t == 'heavy_impact' || t == 'heavy impact') {
        await HapticFeedback.heavyImpact();
        return;
      } else if (t == 'soft_impact' || t == 'soft impact') {
        await HapticFeedback.lightImpact();
        return;
      } else if (t == 'rigid_impact' || t == 'rigid impact') {
        await HapticFeedback.heavyImpact();
        return;
      } else if (t == 'success_notification' || t == 'success notification') {
        await HapticFeedback.successNotification();
        return;
      } else if (t == 'warning_notification' || t == 'warning notification') {
        await HapticFeedback.warningNotification();
        return;
      } else if (t == 'error_notification' || t == 'error notification') {
        await HapticFeedback.errorNotification();
        return;
      } else if (t == 'selection_changed' || t == 'selection changed') {
        await HapticFeedback.selectionClick();
        return;
      }
    }

    // 4. Default fallback
    await HapticFeedback.vibrate();
  }
}
