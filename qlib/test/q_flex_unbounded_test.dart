import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
// qlib also exports string helpers named endsWith / startsWith, which clash with
// the matchers.
import 'package:qlib/qlib.dart' hide endsWith, startsWith;

/// A CMS item marked grow/shrink becomes an Expanded/Flexible, which Flutter only
/// accepts on a bounded main axis. The layout shell now scrolls, so an auto-height
/// page gives its columns an unbounded height; the item must simply keep its size
/// (there is no free space to hand out) instead of tripping the framework assert.
void main() {
  QPseudoState box({
    String width = 'auto',
    String height = 'auto',
    String direction = 'vertical',
    String display = 'block',
    String? sizing,
  }) =>
      QPseudoState(
        normal: QPseudoStateStyle(
          dimension: QDimension(width: width, height: height, overflowType: 'visible'),
          layout: QLayout(
            displayType: display,
            flex: FlexProp(direction: direction, flexChildSizingType: sizing, flexChildGrow: '1'),
          ),
        ),
      );

  QWidget fixed(String key, double h, {String? sizing}) => QContainer(
        key: Key(key),
        children: const [],
        pseudoState: box(width: '100px', height: '${h}px', sizing: sizing),
      );

  testWidgets('grow/shrink items in an unbounded column keep their size', (tester) async {
    tester.view.physicalSize = const Size(400, 600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: SingleChildScrollView(
          child: QContainer(
            children: [fixed('a', 300, sizing: 'grow'), fixed('b', 400, sizing: 'shrink')],
            pseudoState: box(width: '100%'),
          ),
        ),
      ),
    ));
    expect(tester.takeException(), isNull);
    expect(tester.getSize(find.byKey(const Key('a'))).height, 300);
    expect(tester.getSize(find.byKey(const Key('b'))).height, 400);
  });

  testWidgets('grow still fills a bounded column', (tester) async {
    tester.view.physicalSize = const Size(400, 600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: QContainer(
          children: [
            QContainer(
              key: const Key('grow'),
              children: const [],
              pseudoState: box(width: '100px', height: 'auto', sizing: 'grow'),
            ),
          ],
          pseudoState: box(width: '100%', height: '100%'),
        ),
      ),
    ));
    expect(tester.takeException(), isNull);
    expect(tester.getSize(find.byKey(const Key('grow'))).height, greaterThan(500));
  });
}
