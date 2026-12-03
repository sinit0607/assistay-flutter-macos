import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
// qlib also exports string helpers named endsWith / startsWith, which clash with the matchers.
import 'package:qlib/qlib.dart' hide endsWith, startsWith;

/// Project 847 Tax Configuration: the Classes / Zones / Rates tabs did nothing when clicked. Each tab header
/// carries a CMS On Click action, and a header with its own tap handler wins the gesture arena, so the TabBar's
/// built-in tap-to-select never ran. The web export does both: the action runs AND the tab changes.
void main() {
  QWidget text(String content) => QText(
        pseudoState: QPseudoState(
          normal: QPseudoStateStyle(
            content: content,
            textStyle: QTextStyle(fontSize: '14px'),
          ),
        ),
      );

  QTabHeader header(String label, {VoidCallback? onClick, Key? key}) => QTabHeader(
        key: key,
        actions: onClick == null ? null : QActions(onClick: onClick),
        pseudoState: QPseudoState(
          normal: QPseudoStateStyle(dimension: QDimension(width: 'auto', height: '40px')),
        ),
        children: [text(label)],
      );

  QTabBody body(String label) => QTabBody(children: [text(label)]);

  Widget bar(List<QTab> tabs, {String direction = 'top'}) => MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 600,
            height: 400,
            child: QTabBar(
              children: tabs,
              pseudoState: QPseudoState(
                normal: QPseudoStateStyle(
                  dimension: QDimension(width: '100%', height: 'auto'),
                  qTabBarStyle: QTabBarStyle(tabHeaderSize: '46px', tabDirection: direction),
                ),
              ),
            ),
          ),
        ),
      );

  Future<void> pump(WidgetTester tester, Widget w) async {
    tester.view.physicalSize = const Size(800, 600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(w);
    await tester.pump();
  }

  testWidgets('tapping a header that has an On Click action runs it AND selects the tab', (tester) async {
    var clicks = 0;
    await pump(
      tester,
      bar([
        QTab(headerChildren: [header('Classes', onClick: () => clicks += 0)], bodyChildren: [body('classes body')]),
        QTab(headerChildren: [header('Zones', onClick: () => clicks += 1)], bodyChildren: [body('zones body')]),
      ]),
    );
    expect(find.text('classes body'), findsOneWidget);

    await tester.tap(find.text('Zones'));
    await tester.pumpAndSettle();

    expect(clicks, 1, reason: 'the CMS action still runs');
    expect(find.text('zones body'), findsOneWidget, reason: 'and the tab is selected');
    expect(find.text('classes body'), findsNothing);
  });

  testWidgets('a header without an action still selects its tab', (tester) async {
    await pump(
      tester,
      bar([
        QTab(headerChildren: [header('One')], bodyChildren: [body('one body')]),
        QTab(headerChildren: [header('Two')], bodyChildren: [body('two body')]),
      ]),
    );
    await tester.tap(find.text('Two'));
    await tester.pumpAndSettle();
    expect(find.text('two body'), findsOneWidget);
  });

  testWidgets('a vertical tab bar selects a tab whose header has an action too', (tester) async {
    var clicks = 0;
    await pump(
      tester,
      bar([
        QTab(headerChildren: [header('One', onClick: () {})], bodyChildren: [body('one body')]),
        QTab(headerChildren: [header('Two', onClick: () => clicks++)], bodyChildren: [body('two body')]),
      ], direction: 'left'),
    );
    await tester.tap(find.text('Two'));
    await tester.pumpAndSettle();
    expect(clicks, 1);
    expect(find.text('two body'), findsOneWidget);
  });

  testWidgets('dragging across a header does not select it', (tester) async {
    await pump(
      tester,
      bar([
        QTab(headerChildren: [header('One', onClick: () {})], bodyChildren: [body('one body')]),
        QTab(headerChildren: [header('Two', onClick: () {})], bodyChildren: [body('two body')]),
      ]),
    );
    final center = tester.getCenter(find.text('Two'));
    final gesture = await tester.startGesture(center);
    await gesture.moveBy(const Offset(120, 0)); // well past the touch slop
    await gesture.up();
    await tester.pumpAndSettle();
    expect(find.text('one body'), findsOneWidget);
    expect(find.text('two body'), findsNothing);
  });
}
