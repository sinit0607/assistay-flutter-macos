import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
// qlib also exports string helpers named endsWith / startsWith, which clash with
// the matchers.
import 'package:qlib/qlib.dart' hide endsWith, startsWith;

/// A `display: block` container with `width: auto` that is an item of a row is
/// sized by its content (CSS shrink-to-fit). FlexLayout used to treat the row's
/// loose maximum width as the block's width and stretch everything inside it to
/// that, so each such item became as wide as the whole row: two buttons side by
/// side were ~1100px each and the second was pushed off the screen.
void main() {
  QPseudoState state({
    String width = 'auto',
    String height = 'auto',
    String direction = 'vertical',
    String display = 'block',
  }) =>
      QPseudoState(
        normal: QPseudoStateStyle(
          dimension: QDimension(width: width, height: height, overflowType: 'visible'),
          layout: QLayout(displayType: display, flex: FlexProp(direction: direction)),
        ),
      );

  // A 100x40 leaf.
  QWidget leaf() => QContainer(
        children: const [],
        pseudoState: state(width: '100px', height: '40px'),
      );

  // What a button component looks like: auto-width blocks all the way down to a
  // fixed-size leaf. (A leaf with a declared width never stretched, so it cannot show
  // the problem on its own.)
  QWidget button(String key) => QContainer(
        key: Key(key),
        children: [
          QContainer(children: [leaf()], pseudoState: state()),
        ],
        pseudoState: state(),
      );

  Widget host(QWidget child) => MaterialApp(
        home: Scaffold(
          body: Align(alignment: Alignment.topLeft, child: child),
        ),
      );

  testWidgets('auto-width blocks in a row hug their content', (tester) async {
    tester.view.physicalSize = const Size(1000, 600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(host(QContainer(
      children: [button('a'), button('b')],
      pseudoState: state(width: '100%', direction: 'Horizontal', display: 'flex'),
    )));
    expect(tester.takeException(), isNull); // used to overflow by ~1000px
    expect(tester.getSize(find.byKey(const Key('a'))).width, 100);
    expect(tester.getSize(find.byKey(const Key('b'))).width, 100);
    expect(tester.getTopLeft(find.byKey(const Key('b'))).dx, 100);
  });

  testWidgets('a block in a parent with a definite width still fills it', (tester) async {
    await tester.pumpWidget(host(
      QContainer(
        children: [button('a')],
        pseudoState: state(width: '300px'),
      ),
    ));
    expect(tester.takeException(), isNull);
    // CSS block: width auto fills the containing block when that width is definite.
    expect(tester.getSize(find.byKey(const Key('a'))).width, 300);
  });

  testWidgets('a nested chain of auto blocks under a definite width keeps filling', (tester) async {
    await tester.pumpWidget(host(
      QContainer(
        children: [
          QContainer(key: const Key('mid'), children: [button('a')], pseudoState: state()),
        ],
        pseudoState: state(width: '500px'),
      ),
    ));
    expect(tester.takeException(), isNull);
    expect(tester.getSize(find.byKey(const Key('mid'))).width, 500);
    expect(tester.getSize(find.byKey(const Key('a'))).width, 500);
  });
}
