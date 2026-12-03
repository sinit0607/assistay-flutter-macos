import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qlib/qlib.dart' hide contains;

/// Check Connectivity (DP-011): the network type plus a reachability ping.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  // The test binding replaces dart:io's HttpClient with one that answers every
  // request, which would make every ping look reachable.
  HttpOverrides.global = null;

  const channel = MethodChannel('dev.fluttercommunity.plus/connectivity');
  final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  var reported = <String>['wifi'];

  setUp(() {
    reported = ['wifi'];
    messenger.setMockMethodCallHandler(channel, (call) async => reported);
  });

  test('qConnectivityType picks the first real network', () {
    expect(qConnectivityType([ConnectivityResult.wifi]), 'wifi');
    expect(qConnectivityType([ConnectivityResult.mobile]), 'cellular');
    expect(qConnectivityType([ConnectivityResult.none, ConnectivityResult.ethernet]), 'ethernet');
    expect(qConnectivityType([ConnectivityResult.none]), 'none');
    expect(qConnectivityType([]), 'none');
    expect(qConnectivityType([ConnectivityResult.satellite]), 'other');
  });

  test('qConnectivityResult follows the React rules', () {
    expect(qConnectivityResult('wifi', true), {'type': 'wifi', 'isOnline': true});
    expect(qConnectivityResult('wifi', false), {'type': 'none', 'isOnline': false});
    expect(qConnectivityResult('none', true), {'type': 'unknown', 'isOnline': true});
  });

  test('qNormalizePingUrl adds https, keeps schemes, defaults when blank', () {
    expect(qNormalizePingUrl('example.com/ping'), 'https://example.com/ping');
    expect(qNormalizePingUrl('  http://a.b  '), 'http://a.b');
    expect(qNormalizePingUrl(''), qConnectivityDefaultPingUrl);
  });

  group('qCheckConnectivity', () {
    late HttpServer server;
    late String upUrl;
    late String downUrl;

    setUp(() async {
      server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      server.listen((req) async {
        req.response.statusCode = 404; // any answer means reachable
        await req.response.close();
      });
      upUrl = 'http://127.0.0.1:${server.port}/ping';
      // A port nothing listens on.
      final closed = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      downUrl = 'http://127.0.0.1:${closed.port}/ping';
      await closed.close(force: true);
    });
    tearDown(() => server.close(force: true));

    test('connected and reachable: online, with the network type', () async {
      final status = await qCheckConnectivity(pingUrl: upUrl, timeoutMs: 3000);
      expect(status, {'type': 'wifi', 'isOnline': true});
      expect(connectivityStatus.value, status);
    });

    test('connected but the ping fails ("wifi with no internet"): offline', () async {
      final status = await qCheckConnectivity(pingUrl: downUrl, timeoutMs: 3000);
      expect(status, {'type': 'none', 'isOnline': false});
    });

    test('verifyReachable false: no ping, online means the device reports a network', () async {
      final status = await qCheckConnectivity(pingUrl: downUrl, timeoutMs: 3000, verifyReachable: false);
      expect(status, {'type': 'wifi', 'isOnline': true});
    });

    test('no network: offline without pinging, and onSuccess still fires', () async {
      reported = ['none'];
      Map<String, dynamic>? seen;
      final status = await qCheckConnectivity(
          pingUrl: upUrl, timeoutMs: 3000, onSuccess: (s) => seen = s);
      expect(status, {'type': 'none', 'isOnline': false});
      expect(seen, status);
    });

    test('a failing check returns null and reports through onError', () async {
      messenger.setMockMethodCallHandler(channel, (call) async => throw PlatformException(code: 'x'));
      String? message;
      final status = await qCheckConnectivity(onError: (m) => message = m);
      expect(status, isNull);
      expect(message, contains('Could not check connectivity'));
    });
  });
}
