import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:url_launcher/url_launcher.dart';
import 'q_web_print_stub.dart' if (dart.library.html) 'q_web_print_web.dart';

class QPrint {
  QPrint._();

  /// Convenience overload. Triggers [printCurrentPage].
  static Future<bool> printCurrentPageFromCurrent({
    String documentName = 'Document',
    String paperSize = 'letter',
    String orientation = 'portrait',
    bool showPrintPreview = true,
    BuildContext? context,
  }) {
    return printCurrentPage(
      documentName: documentName,
      paperSize: paperSize,
      orientation: orientation,
      showPrintPreview: showPrintPreview,
      context: context,
    );
  }

  static Future<bool> printExternalPdf({
    required String url,
    String documentName = 'Document',
    String paperSize = 'letter',
    String orientation = 'portrait',
    bool showPrintPreview = true,
  }) async {
    if (url.isEmpty) return false;

    PdfPageFormat pageFormat = _getPaperFormat(paperSize, orientation);

    try {
      final response = await Dio().get<List<int>>(
        url,
        options: Options(responseType: ResponseType.bytes),
      );

      if (response.data != null) {
        await Printing.layoutPdf(
          name: documentName,
          format: pageFormat,
          onLayout: (PdfPageFormat format) async => Uint8List.fromList(response.data!),
        );
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('QPrint Error: $e');
      if (kIsWeb) {
        debugPrint('QPrint: Falling back to url_launcher due to Web CORS/Network error.');
        final uri = Uri.tryParse(url);
        if (uri != null && await canLaunchUrl(uri)) {
          return await launchUrl(uri, webOnlyWindowName: '_blank');
        }
      }
      return false;
    }
  }

  /// Platform-agnostic helper to resolve standard paper format.
  static PdfPageFormat _getPaperFormat(String paperSize, String orientation) {
    PdfPageFormat pageFormat = PdfPageFormat.letter;
    switch (paperSize.toLowerCase()) {
      case 'a3':
        pageFormat = PdfPageFormat.a3;
        break;
      case 'a4':
        pageFormat = PdfPageFormat.a4;
        break;
      case 'a5':
        pageFormat = PdfPageFormat.a5;
        break;
      case 'a6':
        pageFormat = PdfPageFormat.a6;
        break;
      case 'legal':
        pageFormat = PdfPageFormat.legal;
        break;
      case 'letter':
      default:
        pageFormat = PdfPageFormat.letter;
        break;
    }

    if (orientation.toLowerCase() == 'landscape') {
      return pageFormat.landscape;
    }
    return pageFormat.portrait;
  }

  /// Prints the current page across all platforms (Web, Android, iOS, Desktop).
  ///
  /// - **Web (`kIsWeb`)**: Unclips root & nested Flutter web viewports and invokes `window.print()`.
  /// - **Mobile (Android/iOS) & Desktop**: Rasterizes render context / generates multi-page PDF bytes via `printing` engine.
  static Future<bool> printCurrentPage({
    String documentName = 'Document',
    String paperSize = 'letter',
    String orientation = 'portrait',
    bool showPrintPreview = true,
    BuildContext? context,
  }) async {
    try {
      final PdfPageFormat pageFormat = _getPaperFormat(paperSize, orientation);

      // 1️⃣ Web Platform (Browser Print Engine with expanded viewport height)
      if (kIsWeb) {
        final webPrintSuccess = await printWebPageImpl();
        if (webPrintSuccess) return true;
      }

      // 2️⃣ Native Platforms (Android, iOS, Windows, macOS, Linux)
      Uint8List? capturedImageBytes;

      if (context != null) {
        try {
          final boundary = context.findRenderObject();
          if (boundary is RenderRepaintBoundary) {
            final image = await boundary.toImage(pixelRatio: 2.0);
            final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
            if (byteData != null) {
              capturedImageBytes = byteData.buffer.asUint8List();
            }
          }
        } catch (boundaryError) {
          debugPrint('QPrint context capture notice: $boundaryError');
        }
      }

      await Printing.layoutPdf(
        name: documentName,
        format: pageFormat,
        onLayout: (PdfPageFormat format) async {
          final pdfDoc = pw.Document();

          if (capturedImageBytes != null) {
            final image = pw.MemoryImage(capturedImageBytes);
            pdfDoc.addPage(
              pw.Page(
                pageFormat: format,
                build: (pw.Context ctx) => pw.FullPage(
                  ignoreMargins: true,
                  child: pw.Image(image, fit: pw.BoxFit.contain),
                ),
              ),
            );
          } else {
            pdfDoc.addPage(
              pw.MultiPage(
                pageFormat: format,
                build: (pw.Context ctx) => [
                  pw.Header(
                    level: 0,
                    child: pw.Text(
                      documentName,
                      style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
                    ),
                  ),
                  pw.Padding(
                    padding: const pw.EdgeInsets.symmetric(vertical: 10),
                    child: pw.Text('Full Page Content'),
                  ),
                ],
              ),
            );
          }
          return pdfDoc.save();
        },
      );
      return true;
    } catch (e) {
      debugPrint('QPrint.printCurrentPage error: $e');
      return false;
    }
  }
}



