import 'package:flutter/foundation.dart' show kIsWeb, defaultTargetPlatform, TargetPlatform;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show HapticFeedback, SystemSound, SystemSoundType;
import 'package:mobile_scanner/mobile_scanner.dart';

/// Raw data of the most recent accepted scan — what a widget bound to the CMS
/// "Store Raw Data In" state displays.
final ValueNotifier<String?> lastScannedBarcode = ValueNotifier(null);

/// The scanner opens a full-screen page, but CMS actions run inside bloc
/// handlers, which have no BuildContext. app_main hands over the router's
/// navigator key at startup — the same key the app uses for context-less
/// navigation — so the action can present from anywhere.
///
/// A key rather than a context: MaterialApp.router's builder runs ABOVE the
/// router's Navigator, so a context captured there has no Navigator ancestor.
GlobalKey<NavigatorState>? _rootNavigatorKey;
void qSetRootNavigatorKey(GlobalKey<NavigatorState> key) =>
    _rootNavigatorKey = key;

/// mobile_scanner has an implementation for Android, iOS, macOS and the web only. On Linux and Windows starting
/// it throws MissingPluginException, which the plugin does not catch (it only handles its own exceptions), so
/// the scanner page would never get to show anything. Checked up front instead.
bool get _scannerSupported =>
    kIsWeb ||
    defaultTargetPlatform == TargetPlatform.android ||
    defaultTargetPlatform == TargetPlatform.iOS ||
    defaultTargetPlatform == TargetPlatform.macOS;

/// CMS format toggle -> the scanner's format enum. Names match the labels in
/// the reference (QR Code, EAN-13, ...).
const Map<String, BarcodeFormat> _formatByName = {
  'qr': BarcodeFormat.qrCode,
  'ean13': BarcodeFormat.ean13,
  'ean8': BarcodeFormat.ean8,
  'upca': BarcodeFormat.upcA,
  'code128': BarcodeFormat.code128,
  'code39': BarcodeFormat.code39,
  'dataMatrix': BarcodeFormat.dataMatrix,
  'pdf417': BarcodeFormat.pdf417,
};

/// Scan Barcode (Pickers · PK-003).
///
/// Opens the camera scanner and resolves to the scanned value, or null when the
/// user backs out. Parameter names mirror the ReactJS util (ScanBarcode.js) so
/// both platforms read the same CMS configuration.
///
///   formats             which symbologies to accept, by CMS toggle name;
///                       an empty set means "every format the scanner knows"
///   showViewfinderOverlay / viewfinderColor / instructionText   scanner chrome
///   showFlashToggle     torch button (hidden where the camera has no torch)
///   showCameraSwitch    front/back button
///   hapticOnScan        vibrate on an accepted scan
///   beepOnScan          play the system click on an accepted scan
///   autoCloseAfterScan  close the scanner on the first accepted scan
///   continuousScanMode  keep scanning, reporting each accepted scan
///   scanCooldownMs      ignore repeats of the same code within this window
Future<String?> qScanBarcode({
  BuildContext? context,
  String scanType = 'QR + Barcode',
  Set<String> formats = const {},
  bool showViewfinderOverlay = true,
  String viewfinderColor = '#4a9eff',
  String instructionText = 'Point camera at barcode',
  bool showFlashToggle = true,
  bool showCameraSwitch = true,
  bool hapticOnScan = true,
  /// Haptic style on scan: "success", "warning", "error", "light", "medium",
  /// "heavy". Matches the CMS `barcodeHapticType` field and the iOS mapping.
  String hapticType = 'success',
  bool beepOnScan = false,
  bool autoCloseAfterScan = true,
  bool continuousScanMode = false,
  int scanCooldownMs = 1500,
  void Function(String rawData)? onScan,
  void Function(String message)? onError,
  void Function()? onCancel,
}) async {
  if (!_scannerSupported) {
    const msg = 'The scanner is not available on this platform.';
    onError?.call(msg);
    return null;
  }

  final navigator = context != null
      ? Navigator.maybeOf(context, rootNavigator: true)
      : _rootNavigatorKey?.currentState;
  if (navigator == null) {
    const msg = 'The scanner could not be opened: no active screen.';
    onError?.call(msg);
    return null;
  }

  final selected = formats
      .map((name) => _formatByName[name])
      .whereType<BarcodeFormat>()
      .toList();

  final result = await navigator.push<String>(
    MaterialPageRoute<String>(
      fullscreenDialog: true,
      builder: (_) => _QBarcodeScannerPage(
        formats: selected,
        showViewfinderOverlay: showViewfinderOverlay,
        viewfinderColor: _parseColor(viewfinderColor),
        instructionText: instructionText,
        showFlashToggle: showFlashToggle,
        showCameraSwitch: showCameraSwitch,
        hapticOnScan: hapticOnScan,
        hapticType: hapticType,
        beepOnScan: beepOnScan,
        autoCloseAfterScan: autoCloseAfterScan,
        continuousScanMode: continuousScanMode,
        scanCooldownMs: scanCooldownMs,
        onScan: (value) {
          lastScannedBarcode.value = value;
          onScan?.call(value);
        },
        onError: onError,
      ),
    ),
  );

  if (result == null) onCancel?.call();
  return result;
}

class _QBarcodeScannerPage extends StatefulWidget {
  const _QBarcodeScannerPage({
    required this.formats,
    required this.showViewfinderOverlay,
    required this.viewfinderColor,
    required this.instructionText,
    required this.showFlashToggle,
    required this.showCameraSwitch,
    required this.hapticOnScan,
    required this.hapticType,
    required this.beepOnScan,
    required this.autoCloseAfterScan,
    required this.continuousScanMode,
    required this.scanCooldownMs,
    required this.onScan,
    this.onError,
  });

  final List<BarcodeFormat> formats;
  final bool showViewfinderOverlay;
  final Color viewfinderColor;
  final String instructionText;
  final bool showFlashToggle;
  final bool showCameraSwitch;
  final bool hapticOnScan;
  final String hapticType;
  final bool beepOnScan;
  final bool autoCloseAfterScan;
  final bool continuousScanMode;
  final int scanCooldownMs;
  final void Function(String value) onScan;
  final void Function(String message)? onError;

  @override
  State<_QBarcodeScannerPage> createState() => _QBarcodeScannerPageState();
}

class _QBarcodeScannerPageState extends State<_QBarcodeScannerPage> {
  late final MobileScannerController _controller = MobileScannerController(
    formats: widget.formats,
    detectionSpeed: DetectionSpeed.noDuplicates,
  );

  String? _lastValue;
  DateTime? _lastAt;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) {
    final value = capture.barcodes
        .map((b) => b.rawValue)
        .firstWhere((v) => v != null && v.isNotEmpty, orElse: () => null);
    if (value == null) return;

    // Cooldown applies per value, so a different code still scans immediately.
    final now = DateTime.now();
    if (_lastValue == value &&
        _lastAt != null &&
        now.difference(_lastAt!).inMilliseconds < widget.scanCooldownMs) {
      return;
    }
    _lastValue = value;
    _lastAt = now;

    if (widget.hapticOnScan) _doHaptic(widget.hapticType);
    if (widget.beepOnScan) SystemSound.play(SystemSoundType.click);

    widget.onScan(value);

    if (widget.autoCloseAfterScan && !widget.continuousScanMode) {
      Navigator.of(context).pop(value);
    }
  }

  /// Dispatch haptic feedback by CMS `barcodeHapticType` name.
  /// Matches the iOS mapping: success/warning/error/light/medium/heavy.
  static void _doHaptic(String type) {
    switch (type.toLowerCase()) {
      case 'light':
        HapticFeedback.lightImpact();
        break;
      case 'heavy':
        HapticFeedback.heavyImpact();
        break;
      case 'selection':
        HapticFeedback.selectionClick();
        break;
      // "success", "warning", "error", and "medium" all map to mediumImpact
      // on Flutter (no notification-style feedback in the standard API).
      default:
        HapticFeedback.mediumImpact();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          MobileScanner(
            controller: _controller,
            onDetect: _onDetect,
            errorBuilder: (context, error) {
              // A denied camera permission lands here rather than as an
              // exception, so report it and let the user back out.
              widget.onError?.call(error.errorDetails?.message ??
                  'The camera is not available.');
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    error.errorDetails?.message ?? 'The camera is not available.',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              );
            },
          ),
          if (widget.showViewfinderOverlay) _viewfinder(),
          _chrome(),
        ],
      ),
    );
  }

  Widget _viewfinder() {
    return IgnorePointer(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 240,
              height: 240,
              decoration: BoxDecoration(
                border: Border.all(color: widget.viewfinderColor, width: 3),
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              widget.instructionText,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }

  Widget _chrome() {
    return SafeArea(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.close, color: Colors.white),
            onPressed: () => Navigator.of(context).pop(),
          ),
          Row(
            children: [
              if (widget.showFlashToggle)
                IconButton(
                  icon: const Icon(Icons.flash_on, color: Colors.white),
                  onPressed: () => _controller.toggleTorch(),
                ),
              if (widget.showCameraSwitch)
                IconButton(
                  icon: const Icon(Icons.cameraswitch, color: Colors.white),
                  onPressed: () => _controller.switchCamera(),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// "#RRGGBB" (or "RRGGBB") -> Color, falling back to the CMS default accent.
Color _parseColor(String value) {
  final v = value.trim().replaceFirst('#', '');
  if (v.length == 6) {
    final rgb = int.tryParse(v, radix: 16);
    if (rgb != null) return Color(0xFF000000 | rgb);
  }
  return const Color(0xFF4A9EFF);
}
