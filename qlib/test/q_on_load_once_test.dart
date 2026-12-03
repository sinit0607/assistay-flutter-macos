import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
// qlib also exports string helpers named endsWith / startsWith, which clash with the matchers.
import 'package:qlib/qlib.dart' hide endsWith, startsWith;

/// A widget's On Load should fire once per mount.
///
/// Project 847: every list page requested its data twice on load. FlexLayout wraps each child in a QWrapper and
/// hands the wrapper the child's `actions`; the wrapper ran the On Load, and so did the child itself.
void main() {
  Widget host(Widget child) => MaterialApp(home: Scaffold(body: child));

  testWidgets('a flex child with an On Load fires it once, not once for the wrapper and once for the child', (tester) async {
    var loads = 0;
    await tester.pumpWidget(
      host(
        QFlex(
          children: [
            QFlex(
              key: const Key('child'),
              actions: QActions(onLoad: () => loads++),
              children: const [],
            ),
          ],
        ),
      ),
    );
    await tester.pump();

    expect(loads, 1);
  });

  testWidgets('each flex child with an On Load fires its own, once', (tester) async {
    final fired = <String>[];
    await tester.pumpWidget(
      host(
        QFlex(
          children: [
            for (final name in ['a', 'b', 'c'])
              QFlex(
                key: Key(name),
                actions: QActions(onLoad: () => fired.add(name)),
                children: const [],
              ),
          ],
        ),
      ),
    );
    await tester.pump();

    expect(fired..sort(), ['a', 'b', 'c']);
  });

  testWidgets('a rebuild of the parents is not a mount', (tester) async {
    var loads = 0;
    final rebuild = ValueNotifier<int>(0);
    await tester.pumpWidget(
      host(
        ValueListenableBuilder<int>(
          valueListenable: rebuild,
          builder: (context, tick, _) => QFlex(
            children: [
              QFlex(
                key: const Key('child'),
                actions: QActions(onLoad: () => loads++),
                children: [
                  QText(pseudoState: QPseudoState(normal: QPseudoStateStyle(content: 'tick $tick'))),
                ],
              ),
            ],
          ),
        ),
      ),
    );
    await tester.pump();
    rebuild.value++;
    await tester.pump();
    rebuild.value++;
    await tester.pump(const Duration(milliseconds: 300));

    expect(loads, 1);
  });

  testWidgets('clicks still work on a flex child (the wrapper keeps its click handling)', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      host(
        QFlex(
          children: [
            QFlex(
              key: const Key('child'),
              actions: QActions(onClick: () => taps++),
              pseudoState: QPseudoState(
                normal: QPseudoStateStyle(dimension: QDimension(width: '100px', height: '40px', overflowType: 'visible')),
              ),
              children: const [],
            ),
          ],
        ),
      ),
    );
    await tester.tap(find.byKey(const Key('child')));
    await tester.pump();

    expect(taps, 1);
  });
}
