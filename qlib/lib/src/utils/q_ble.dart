import 'dart:async';
import 'package:flutter/foundation.dart'
    show kIsWeb, defaultTargetPlatform, TargetPlatform;
import 'package:flutter_blue_plus/flutter_blue_plus.dart';

/// A Bluetooth device found during a scan. Mirrors the React `{ id, name }`
/// shape, plus signal strength.
class BleDevice {
  final String id;
  final String name;
  final int rssi;
  const BleDevice({required this.id, required this.name, required this.rssi});

  Map<String, dynamic> toMap() => {'id': id, 'name': name, 'rssi': rssi};

  @override
  String toString() => '$name ($id) ${rssi}dBm';
}

/// Result of a BLE scan.
class BleScanResult {
  final bool ok;
  final List<BleDevice> devices;
  final String? error;
  const BleScanResult({required this.ok, this.devices = const [], this.error});
}

/// Bluetooth / BLE Scan (Hardware & Sensors · HW-001). Mobile only.
///
/// Scans for BLE devices for [scanDurationSec] seconds and returns every device
/// seen (de-duplicated by id). `flutter_blue_plus` speaks BLE only — Classic
/// (BR/EDR) has no scan API, so a "Classic" [scanType] still runs a BLE scan
/// (the arg is accepted for parity with the CMS/React field).
///
///   scanType         "BLE (Low Energy)" | "Classic" | "Both" (informational)
///   scanDurationSec  seconds to scan (<=0 falls back to 5)
///   serviceUuidFilter  only surface devices advertising this service UUID
///                      (16-bit like "180D", or a full 128-bit UUID); blank/invalid = any
Future<BleScanResult> qBleScan({
  String scanType = 'BLE (Low Energy)',
  int scanDurationSec = 5,
  String serviceUuidFilter = '',
  void Function(List<BleDevice> devices)? onSuccess,
  void Function(String message)? onError,
}) async {
  bool supported = false;
  try {
    supported = await FlutterBluePlus.isSupported;
  } catch (_) {
    supported = false;
  }
  if (!supported) {
    const msg = 'Bluetooth is not supported on this device.';
    onError?.call(msg);
    return const BleScanResult(ok: false, error: msg);
  }

  // Bluetooth turned off? Prompt the user instead of failing: on Android,
  // FlutterBluePlus.turnOn() shows the system "allow this app to turn on
  // Bluetooth?" dialog (BLUETOOTH_CONNECT is injected with the feature). iOS
  // has no API to enable Bluetooth programmatically — surface a clear message
  // (the OS shows its own Bluetooth-off alert when the scan is attempted).
  Future<BluetoothAdapterState> settledAdapterState() =>
      FlutterBluePlus.adapterState
          .where((s) =>
              s == BluetoothAdapterState.on || s == BluetoothAdapterState.off)
          .first;
  var adapterState = await FlutterBluePlus.adapterState
      .where((s) => s != BluetoothAdapterState.unknown)
      .first;
  if (adapterState != BluetoothAdapterState.on) {
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      try {
        await FlutterBluePlus.turnOn();
        adapterState = await settledAdapterState();
      } catch (_) {
        // User declined the dialog — handled below.
      }
    }
    if (adapterState != BluetoothAdapterState.on) {
      const msg = 'Bluetooth is turned off. Please turn it on and try again.';
      onError?.call(msg);
      return const BleScanResult(ok: false, error: msg);
    }
  }

  final int duration = scanDurationSec > 0 ? scanDurationSec : 5;
  final withServices = <Guid>[];
  final filter = _parseServiceUuid(serviceUuidFilter);
  if (filter != null) withServices.add(filter);

  final found = <String, BleDevice>{};
  StreamSubscription<List<ScanResult>>? sub;

  try {
    sub = FlutterBluePlus.onScanResults.listen((results) {
      for (final r in results) {
        final id = r.device.remoteId.str;
        found.putIfAbsent(
          id,
          () => BleDevice(
            id: id,
            name: r.device.platformName.isNotEmpty
                ? r.device.platformName
                : '(unnamed)',
            rssi: r.rssi,
          ),
        );
      }
    });

    // startScan returns once scanning begins; the plugin auto-stops after
    // `timeout`. Throws if Bluetooth is off / permission denied — caught below.
    await FlutterBluePlus.startScan(
      timeout: Duration(seconds: duration),
      withServices: withServices,
    );
    await Future<void>.delayed(Duration(seconds: duration));
    if (FlutterBluePlus.isScanningNow) {
      await FlutterBluePlus.stopScan();
    }
    await sub.cancel();

    final devices = found.values.toList();
    onSuccess?.call(devices);
    return BleScanResult(ok: true, devices: devices);
  } catch (e) {
    await sub?.cancel();
    try {
      await FlutterBluePlus.stopScan();
    } catch (_) {
      // scan already stopped
    }
    onError?.call(e.toString());
    return BleScanResult(ok: false, error: e.toString());
  }
}

/// Parse a service-UUID filter leniently: accept a 16-bit ("180D") or full
/// 128-bit UUID, ignore blanks/garbage (so a bad filter doesn't crash the scan).
Guid? _parseServiceUuid(String value) {
  final v = value.trim();
  if (v.isEmpty) return null;
  try {
    return Guid(v);
  } catch (_) {
    return null;
  }
}
