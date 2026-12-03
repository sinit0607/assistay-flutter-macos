import 'dart:js_interop';

@JS('EyeDropper')
extension type EyeDropper._(JSObject _) implements JSObject {
  external EyeDropper();
  external JSPromise<EyeDropperResult> open();
}

@JS()
extension type EyeDropperResult._(JSObject _) implements JSObject {
  external String get sRGBHex;
}

bool get isEyeDropperSupported => true;

/// Web implementation using the browser EyeDropper API (Chrome 95+, Edge).
Future<String?> pickColorWithEyeDropper() async {
  try {
    final eyedropper = EyeDropper();
    final result = await eyedropper.open().toDart;
    return result.sRGBHex;
  } catch (_) {
    // User cancelled, unsupported browser, or EyeDropper not available
    return null;
  }
}
