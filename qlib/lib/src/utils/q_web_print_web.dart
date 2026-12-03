// ignore: avoid_web_libraries_in_flutter
import 'dart:async';
import 'dart:html' as html;

Future<bool> printWebPageImpl() async {
  try {
    const String printStyleId = 'flutter-web-print-styles';
    var existingStyle = html.document.getElementById(printStyleId);
    if (existingStyle != null) {
      existingStyle.remove();
    }

    final html.Element? body = html.document.body;
    final int viewHeight = html.window.innerHeight ?? 800;

    // 1️⃣ Measure exact bottom boundary of content elements to prevent trailing blank pages
    final scrollableNodes = <html.Element>[];
    final allNodes = html.document.querySelectorAll('*');
    double maxContentBottom = (body?.clientHeight ?? viewHeight).toDouble();

    for (final node in allNodes) {
      final rect = node.getBoundingClientRect();
      final num bottomPos = rect.bottom;
      if (bottomPos.toDouble() > maxContentBottom && bottomPos < 20000) {
        maxContentBottom = bottomPos.toDouble();
      }
      if (node.scrollHeight > node.clientHeight + 10) {
        scrollableNodes.add(node);
      }
    }


    final int targetScrollHeight = maxContentBottom.ceil();

    // 2️⃣ PROGRAMMATIC SCROLL: Scroll down step-by-step to force lazy Flutter widgets to render
    final int originalY = html.window.scrollY ?? 0;
    int currentY = 0;
    while (currentY < targetScrollHeight) {
      html.window.scrollTo(0, currentY);
      for (final node in scrollableNodes) {
        node.scrollTop = currentY;
      }
      await Future.delayed(const Duration(milliseconds: 35));
      currentY += (viewHeight * 0.5).toInt();
    }

    // Scroll back to top after triggering lazy item loads
    html.window.scrollTo(0, 0);
    for (final node in scrollableNodes) {
      node.scrollTop = 0;
    }
    await Future.delayed(const Duration(milliseconds: 70));

    // 3️⃣ Force inline element heights & overflow unclip so print engine sees full page
    final List<({html.Element element, String height, String overflow, String position})> savedStyles = [];
    for (final node in allNodes) {
      if (node is html.HtmlElement) {
        savedStyles.add((
          element: node,
          height: node.style.height,
          overflow: node.style.overflow,
          position: node.style.position,
        ));

        node.style.overflow = 'visible';
        if (node.scrollHeight > viewHeight) {
          node.style.height = '${node.scrollHeight}px';
        }
      }
    }

    if (body != null) {
      body.style.overflow = 'visible';
      body.style.height = '${targetScrollHeight}px';
    }

    // 4️⃣ Inject CSS print rule overrides that preserve Flutter Web canvas rendering and prevent blank trailing pages
    final html.StyleElement styleEl = html.StyleElement()
      ..id = printStyleId
      ..innerHtml = '''
@media print {
  @page {
    size: auto;
    margin: 5mm;
  }
  html, body {
    height: ${targetScrollHeight}px !important;
    max-height: ${targetScrollHeight}px !important;
    overflow: hidden !important;
    background-color: #ffffff !important;
    -webkit-print-color-adjust: exact !important;
    print-color-adjust: exact !important;
  }
  flutter-view, flt-glass-pane, flt-scene-host, [role="main"] {
    height: ${targetScrollHeight}px !important;
    max-height: ${targetScrollHeight}px !important;
    overflow: visible !important;
    opacity: 1 !important;
    visibility: visible !important;
    page-break-after: avoid !important;
    break-after: avoid !important;
  }
  canvas, flt-clip, flt-picture, flt-scene, flt-transform {
    overflow: visible !important;
    opacity: 1 !important;
    visibility: visible !important;
    -webkit-print-color-adjust: exact !important;
    print-color-adjust: exact !important;
  }
  ::-webkit-scrollbar {
    display: none !important;
  }
}
''';
    html.document.head?.children.add(styleEl);




    // 5️⃣ Open native browser print dialog
    html.window.print();

    // 6️⃣ Reset scroll position and restore original inline styles
    html.window.scrollTo(0, originalY);
    Timer(const Duration(milliseconds: 600), () {
      for (final item in savedStyles) {
        item.element.style.height = item.height;
        item.element.style.overflow = item.overflow;
        item.element.style.position = item.position;
      }
      if (body != null) {
        body.style.height = '';
        body.style.overflow = '';
      }
    });

    return true;
  } catch (e) {
    print('Error executing web print scroll capture: $e');
    return false;
  }
}












