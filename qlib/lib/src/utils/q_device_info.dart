import 'dart:ui' show PlatformDispatcher;

import 'package:battery_plus/battery_plus.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart'
    show ValueNotifier, defaultTargetPlatform, kIsWeb, TargetPlatform;
import 'package:package_info_plus/package_info_plus.dart';

/// The most recently fetched device info, for pages bound to it.
final ValueNotifier<Map<String, dynamic>?> deviceInfo = ValueNotifier(null);

/// Get Device Info (Device & Platform · DP-009).
///
/// Returns a map holding exactly the fields whose CMS toggle is on. Every
/// field is best-effort: one platform channel failing (or a value a platform
/// simply does not expose) leaves that key null rather than failing the action.
///
/// Connection type is accepted for CMS parity but always null: it needs
/// connectivity_plus, and DP-011 Check Connectivity owns that field.
Future<Map<String, dynamic>> qGetDeviceInfo({
  bool deviceModel = true,
  bool osName = true,
  bool osVersion = true,
  bool screenWidth = true,
  bool screenHeight = true,
  bool pixelRatio = true,
  bool isPhysicalDevice = true,
  bool appVersion = true,
  bool buildNumber = true,
  bool locale = true,
  bool timezone = true,
  bool batteryLevel = false,
  bool batteryCharging = false,
  bool connectionType = false,
  void Function(Map<String, dynamic> info)? onSuccess,
  void Function(String message)? onError,
}) async {
  final info = <String, dynamic>{};

  try {
    if (deviceModel || osName || osVersion || isPhysicalDevice) {
      final native = await _nativeInfo();
      if (deviceModel) info['deviceModel'] = native.model;
      if (osName) info['osName'] = native.osName;
      if (osVersion) info['osVersion'] = native.osVersion;
      if (isPhysicalDevice) info['isPhysicalDevice'] = native.isPhysical;
    }

    if (screenWidth || screenHeight || pixelRatio) {
      final view = PlatformDispatcher.instance.views.first;
      final ratio = view.devicePixelRatio;
      // Logical pixels — the same unit widget layout uses.
      if (screenWidth) info['screenWidth'] = view.physicalSize.width / ratio;
      if (screenHeight) info['screenHeight'] = view.physicalSize.height / ratio;
      if (pixelRatio) info['pixelRatio'] = ratio;
    }

    if (appVersion || buildNumber) {
      final pkg = await PackageInfo.fromPlatform();
      if (appVersion) info['appVersion'] = pkg.version;
      if (buildNumber) info['buildNumber'] = pkg.buildNumber;
    }

    if (locale) info['locale'] = PlatformDispatcher.instance.locale.toLanguageTag();

    if (timezone) {
      final now = DateTime.now();
      info['timezone'] = now.timeZoneName;
      info['timezoneOffsetMinutes'] = now.timeZoneOffset.inMinutes;
    }

    if (batteryLevel || batteryCharging) {
      // Desktop/web have no battery API in battery_plus; a platform that
      // cannot answer leaves the field null rather than failing the action.
      final battery = Battery();
      if (batteryLevel) {
        try {
          info['batteryLevel'] = await battery.batteryLevel;
        } catch (_) {
          info['batteryLevel'] = null;
        }
      }
      if (batteryCharging) {
        try {
          final state = await battery.batteryState;
          info['batteryCharging'] = state == BatteryState.charging ||
              state == BatteryState.full;
        } catch (_) {
          info['batteryCharging'] = null;
        }
      }
    }

    // Accepted for CMS parity; see the doc comment above.
    if (connectionType) info['connectionType'] = null;

    deviceInfo.value = info;
    onSuccess?.call(info);
    return info;
  } catch (e) {
    final msg = 'Could not read the device info: $e';
    onError?.call(msg);
    // Whatever was gathered before the failure is still useful to the caller.
    deviceInfo.value = info;
    return info;
  }
}

class _NativeInfo {
  final String? model;
  final String? osName;
  final String? osVersion;
  final bool? isPhysical;
  const _NativeInfo({this.model, this.osName, this.osVersion, this.isPhysical});
}

/// Normalise the per-platform shapes device_info_plus returns into the four
/// fields the CMS asks for. Unknown platforms fall back to nulls.
Future<_NativeInfo> _nativeInfo() async {
  final plugin = DeviceInfoPlugin();

  if (kIsWeb) {
    final web = await plugin.webBrowserInfo;
    return _NativeInfo(
      model: web.browserName.name,
      osName: 'web',
      osVersion: web.appVersion,
      // A browser is never a "physical device" in the emulator-detection sense.
      isPhysical: false,
    );
  }

  switch (defaultTargetPlatform) {
    case TargetPlatform.android:
      final a = await plugin.androidInfo;
      return _NativeInfo(
        model: '${a.manufacturer} ${a.model}'.trim(),
        osName: 'Android',
        osVersion: a.version.release,
        isPhysical: a.isPhysicalDevice,
      );
    case TargetPlatform.iOS:
      final i = await plugin.iosInfo;
      return _NativeInfo(
        // utsname.machine is the hardware id ("iPhone16,2"); `model` is the
        // generic family ("iPhone"), so prefer the specific one.
        model: i.utsname.machine.isNotEmpty ? i.utsname.machine : i.model,
        osName: i.systemName,
        osVersion: i.systemVersion,
        isPhysical: i.isPhysicalDevice,
      );
    case TargetPlatform.macOS:
      final m = await plugin.macOsInfo;
      return _NativeInfo(
        model: m.model,
        osName: 'macOS',
        osVersion: m.osRelease,
        isPhysical: true,
      );
    case TargetPlatform.windows:
      final w = await plugin.windowsInfo;
      return _NativeInfo(
        model: w.productName,
        osName: 'Windows',
        osVersion: w.displayVersion,
        isPhysical: true,
      );
    case TargetPlatform.linux:
      final l = await plugin.linuxInfo;
      return _NativeInfo(
        model: l.prettyName,
        osName: 'Linux',
        osVersion: l.versionId,
        isPhysical: true,
      );
    default:
      return const _NativeInfo();
  }
}
