import 'package:device_calendar_plus_platform_interface/device_calendar_plus_platform_interface.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qlib/src/utils/app_permission_handler.dart';
import 'package:qlib/src/utils/q_calendar_event.dart';
import 'package:qlib/src/utils/q_scan_barcode.dart';

/// device_calendar_plus is federated: its Android / iOS packages register themselves at app start, which a test
/// does not do, so the calendar is reached through this fake. Every call is recorded and answered "denied", so
/// the helper stops after asking for access.
class _RecordingCalendarPlatform extends DeviceCalendarPlusPlatform {
  _RecordingCalendarPlatform(this.calls);
  final List<String> calls;

  @override
  dynamic noSuchMethod(Invocation invocation) {
    calls.add(invocation.memberName.toString());
    return Future<String?>.value('denied');
  }
}

/// macOS and Linux have no permission_handler and no device_calendar_plus implementation, and Linux and Windows
/// have no mobile_scanner. These tests pin what the qlib code does there: it must not call the missing plugins (a
/// call throws MissingPluginException).
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const permissionChannel = MethodChannel('flutter.baseflow.com/permissions/methods');
  const urlChannel = MethodChannel('plugins.flutter.io/url_launcher');
  final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  late List<String> permissionCalls;
  late List<String> calendarCalls;
  late List<String> urlCalls;

  setUp(() {
    permissionCalls = [];
    calendarCalls = [];
    urlCalls = [];
    // 1 is PermissionStatus.granted.
    messenger.setMockMethodCallHandler(permissionChannel, (call) async {
      permissionCalls.add(call.method);
      return 1;
    });
    DeviceCalendarPlusPlatform.instance = _RecordingCalendarPlatform(calendarCalls);
    messenger.setMockMethodCallHandler(urlChannel, (call) async {
      urlCalls.add(call.method);
      return false;
    });
  });

  tearDown(() {
    debugDefaultTargetPlatformOverride = null;
    messenger.setMockMethodCallHandler(permissionChannel, null);
    messenger.setMockMethodCallHandler(urlChannel, null);
  });

  for (final platform in [TargetPlatform.macOS, TargetPlatform.linux]) {
    group('permissions on $platform (no permission_handler implementation)', () {
      setUp(() => debugDefaultTargetPlatformOverride = platform);

      test('request and check report granted without calling the plugin', () async {
        expect(await AppPermissionHandler.requestPermission('camera'), isTrue);
        expect(await AppPermissionHandler.requestPermission('Microphone'), isTrue);
        expect(await AppPermissionHandler.checkPermissionStatus('location'), isTrue);
        expect(permissionCalls, isEmpty);
      });

      test('names the desktop list does not allow are still refused', () async {
        expect(await AppPermissionHandler.requestPermission('contacts'), isFalse);
        expect(await AppPermissionHandler.checkPermissionStatus('calendar'), isFalse);
        expect(permissionCalls, isEmpty);
      });

      test('opening the app settings says it could not, without calling the plugin', () async {
        expect(await AppPermissionHandler.openAppSettings('camera'), isFalse);
        expect(permissionCalls, isEmpty);
      });
    });
  }

  test('permissions on Android still go to the plugin', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    expect(await AppPermissionHandler.checkPermissionStatus('camera'), isTrue);
    expect(permissionCalls, ['checkPermissionStatus']);
  });

  group('calendar events', () {
    final details = QCalendarEventDetails(
      title: 'Standup',
      start: DateTime.utc(2026, 11, 20, 9),
      end: DateTime.utc(2026, 11, 20, 10),
    );

    test('macOS uses the link / .ics fallback, not the calendar plugin', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      await QCalendarEvent().createEvent(details);
      expect(calendarCalls, isEmpty);
      expect(urlCalls, isNotEmpty, reason: 'the web fallback asks url_launcher');
    });

    test('Linux uses the link / .ics fallback, not the calendar plugin', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.linux;
      await QCalendarEvent().createEvent(details);
      expect(calendarCalls, isEmpty);
      expect(urlCalls, isNotEmpty);
    });

    test('Android and iOS still use device_calendar_plus', () async {
      for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
        calendarCalls.clear();
        urlCalls.clear();
        debugDefaultTargetPlatformOverride = platform;
        await QCalendarEvent().createEvent(details);
        expect(calendarCalls, isNotEmpty, reason: '$platform should call device_calendar_plus');
        expect(urlCalls, isEmpty, reason: '$platform should not use the web fallback');
      }
    });
  });

  group('scan barcode', () {
    for (final platform in [TargetPlatform.linux, TargetPlatform.windows]) {
      test('on $platform it reports "not available" instead of opening the scanner', () async {
        debugDefaultTargetPlatformOverride = platform;
        final errors = <String>[];
        final result = await qScanBarcode(onError: errors.add);
        expect(result, isNull);
        expect(errors, ['The scanner is not available on this platform.']);
      });
    }

    for (final platform in [TargetPlatform.android, TargetPlatform.iOS, TargetPlatform.macOS]) {
      test('on $platform it gets past the platform check (then fails on having no screen, here)', () async {
        debugDefaultTargetPlatformOverride = platform;
        final errors = <String>[];
        final result = await qScanBarcode(onError: errors.add);
        expect(result, isNull);
        expect(errors, ['The scanner could not be opened: no active screen.']);
      });
    }
  });
}
