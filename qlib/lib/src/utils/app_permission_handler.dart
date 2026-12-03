import 'package:flutter/foundation.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:permission_handler/permission_handler.dart' as ph;
import 'app_settings_helper.dart';
class AppPermissionHandler {
  /// permission_handler has no macOS or Linux implementation (its pubspec lists Android, iOS, web and Windows),
  /// so every call there throws MissingPluginException. On those desktops the system asks the first time a
  /// feature touches the camera, microphone, location and so on, so there is nothing to ask up front: report
  /// "granted", which is also what permission_handler_windows answers. A denial still shows up in the feature.
  static bool get _hasNoPermissionPlugin =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.macOS || defaultTargetPlatform == TargetPlatform.linux);

  /// Request a specific permission by name.
  /// Returns [true] if permission is granted, [false] otherwise.
  static Future<bool> requestPermission(String permissionType) async {
    final type = permissionType.toLowerCase();

    // Restrict to only supported Web permissions
    if (kIsWeb) {
      const allowedWebPermissions = [
        'camera',
        'microphone',
        'location',
        'notifications',
        'bluetooth'
      ];
      if (!allowedWebPermissions.contains(type)) {
        return false;
      }
    } else if (defaultTargetPlatform == TargetPlatform.macOS ||
               defaultTargetPlatform == TargetPlatform.windows ||
               defaultTargetPlatform == TargetPlatform.linux) {
      // Restrict to only supported Desktop/macOS permissions
      const allowedDesktopPermissions = [
        'camera',
        'microphone',
        'location',
        'notifications',
        'bluetooth',
        'storage'
      ];
      if (!allowedDesktopPermissions.contains(type)) {
        return false;
      }
    }

    if (_hasNoPermissionPlugin) return true;

    Permission? permission = _getPermission(type);
    if (permission == null) return false;

    final status = await permission.request();
    return status.isGranted;
  }

  /// Check the status of a specific permission without requesting it.
  static Future<bool> checkPermissionStatus(String permissionType) async {
    final type = permissionType.toLowerCase();

    // Restrict to only supported Web permissions
    if (kIsWeb) {
      const allowedWebPermissions = [
        'camera',
        'microphone',
        'location',
        'notifications',
        'bluetooth'
      ];
      if (!allowedWebPermissions.contains(type)) {
        return false;
      }
    } else if (defaultTargetPlatform == TargetPlatform.macOS ||
               defaultTargetPlatform == TargetPlatform.windows ||
               defaultTargetPlatform == TargetPlatform.linux) {
      // Restrict to only supported Desktop/macOS permissions
      const allowedDesktopPermissions = [
        'camera',
        'microphone',
        'location',
        'notifications',
        'bluetooth',
        'storage'
      ];
      if (!allowedDesktopPermissions.contains(type)) {
        return false;
      }
    }

    if (_hasNoPermissionPlugin) return true;

    Permission? permission = _getPermission(type);
    if (permission == null) return false;

    final status = await permission.status;
    return status.isGranted;
  }

  /// Open the app settings.
  static Future<bool> openAppSettings([String? permissionType]) async {
    if (kIsWeb || _hasNoPermissionPlugin) return false;
    
    // Instead of directly calling ph.openAppSettings() which returns immediately,
    // we use our new AppSettingsHelper to wait until the user comes back to the app.
    bool opened = await AppSettingsHelper.openAndWaitForReturn();
    
    if (opened && permissionType != null && permissionType.isNotEmpty) {
      // Because we waited for the user to return, this check will now correctly
      // reflect any changes the user made in the settings!
      return await checkPermissionStatus(permissionType);
    }
    return opened;
  }

  static Permission? _getPermission(String type) {
    switch (type) {
      case 'camera':
        return Permission.camera;
      case 'notifications':
        return Permission.notification;
      case 'location':
        return Permission.location;
      case 'location':
        return Permission.locationWhenInUse;
      case 'locationalways':
      case 'location (always)':
        return Permission.locationAlways;
      case 'microphone':
        return Permission.microphone;
      case 'storage':
        return Permission.storage;
      case 'photos':
      case 'photos / media':
        return Permission.photos;
      case 'contacts':
        return Permission.contacts;
      case 'calendar':
        return Permission.calendarFullAccess;
      case 'bluetooth':
        return Permission.bluetooth;
      default:
        return null;
    }
  }
}
