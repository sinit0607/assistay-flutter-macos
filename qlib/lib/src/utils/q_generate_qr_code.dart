import 'dart:convert';
import 'dart:ui';

import 'package:qr_flutter/qr_flutter.dart';

/// Payload kinds the CMS "Generate QR Code" action can produce. Mirrors the iOS
/// `QQRType` so a given CMS configuration encodes the same content everywhere.
enum QQrType { url, pdf, multiUrl, plainText }

/// One title -> URL pair for a Multi-URL QR. Both values are already resolved by
/// the exporter before they reach the runtime.
class QQrMultiUrl {
  const QQrMultiUrl({this.title = '', required this.url});
  final String title;
  final String url;
}

/// The string that is actually encoded into the QR image.
///
/// Kept separate so the Multi-URL format can change in one place. There is no
/// official CMS format for it yet, so the pairs are serialised as a compact JSON
/// array (same as iOS).
String qQrPayload(QQrType type, String value, List<QQrMultiUrl> multiUrls) {
  if (type != QQrType.multiUrl) return value;
  final valid = multiUrls.where((e) => e.url.trim().isNotEmpty);
  if (valid.isEmpty) return '';
  return jsonEncode([
    for (final e in valid) {'title': e.title, 'url': e.url},
  ]);
}

/// Parses #RGB / #RRGGBB / #RRGGBBAA and rgb()/rgba() (project colour props are
/// often rgba strings). Anything else returns [fallback].
Color qQrColor(String raw, Color fallback) {
  final s = raw.trim();
  if (s.isEmpty) return fallback;

  final rgb = RegExp(r'^rgba?\(([^)]+)\)$', caseSensitive: false).firstMatch(s);
  if (rgb != null) {
    final p = rgb.group(1)!.split(',').map((e) => e.trim()).toList();
    if (p.length < 3) return fallback;
    int ch(String v) => (double.tryParse(v) ?? 0).round().clamp(0, 255);
    final a = p.length > 3 ? ((double.tryParse(p[3]) ?? 1) * 255).round() : 255;
    return Color.fromARGB(a.clamp(0, 255), ch(p[0]), ch(p[1]), ch(p[2]));
  }

  var hex = s.startsWith('#') ? s.substring(1) : s;
  if (!RegExp(r'^[0-9a-fA-F]+$').hasMatch(hex)) return fallback;
  if (hex.length == 3) hex = hex.split('').map((c) => '$c$c').join();
  if (hex.length == 6) return Color(int.parse('FF$hex', radix: 16));
  if (hex.length == 8) {
    // CSS order is RRGGBBAA; Flutter wants AARRGGBB.
    return Color(int.parse('${hex.substring(6)}${hex.substring(0, 6)}', radix: 16));
  }
  return fallback;
}

/// Generates a QR code and returns a PNG `data:` URL (`data:image/png;base64,...`)
/// that [QImage] and any other image widget can render directly. Returns '' when
/// there is nothing to encode or rendering fails — it never throws.
///
/// [size] arrives as a resolved CMS string; invalid / zero / negative values fall
/// back to 200 and the result is capped at 2048 px.
Future<String> qGenerateQrCode({
  QQrType type = QQrType.url,
  String value = '',
  List<QQrMultiUrl> multiUrls = const [],
  String size = '200',
  String foregroundColor = '#000000',
  String backgroundColor = '#FFFFFF',
}) async {
  final payload = qQrPayload(type, value, multiUrls);
  if (payload.trim().isEmpty) return '';

  final parsed = double.tryParse(size.trim()) ?? 0;
  final dimension = (parsed.isFinite && parsed > 0 ? parsed : 200.0).clamp(1.0, 2048.0);
  final fg = qQrColor(foregroundColor, const Color(0xFF000000));
  final bg = qQrColor(backgroundColor, const Color(0xFFFFFFFF));

  try {
    final painter = QrPainter(
      data: payload,
      version: QrVersions.auto,
      errorCorrectionLevel: QrErrorCorrectLevel.M,
      eyeStyle: QrEyeStyle(eyeShape: QrEyeShape.square, color: fg),
      dataModuleStyle: QrDataModuleStyle(dataModuleShape: QrDataModuleShape.square, color: fg),
    );

    // QrPainter leaves the background transparent, so paint it ourselves.
    final recorder = PictureRecorder();
    final canvas = Canvas(recorder);
    final area = Size(dimension, dimension);
    canvas.drawRect(Offset.zero & area, Paint()..color = bg);
    painter.paint(canvas, area);

    final image = await recorder.endRecording().toImage(dimension.round(), dimension.round());
    final bytes = await image.toByteData(format: ImageByteFormat.png);
    if (bytes == null) return '';
    return 'data:image/png;base64,${base64Encode(bytes.buffer.asUint8List())}';
  } catch (_) {
    return '';
  }
}
