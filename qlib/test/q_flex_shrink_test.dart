import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
// qlib also exports string helpers named endsWith / startsWith, which clash with
// the matchers.
import 'package:qlib/qlib.dart' hide contains, endsWith, startsWith;

/// A row of auto-width items that is wider than its container: CSS shrinks them
/// (`flex-shrink: 1`) so their text wraps; Flutter's Flex handed every item the
/// whole row, so the first item took all of it and pushed the rest off the edge
/// (project 517: the title block pushed the "Add Widgets" button off /general).
///
/// The test font (Ahem) draws every glyph as a square of the font size, so a
/// 10px text of N characters is exactly 10 * N px wide.
void main() {
  QPseudoState box({
    String width = 'auto',
    String height = 'auto',
    String direction = 'vertical',
    String display = 'block',
    int? shrink,
  }) =>
      QPseudoState(
        normal: QPseudoStateStyle(
          dimension: QDimension(width: width, height: height, overflowType: 'visible'),
          layout: QLayout(
            displayType: display,
            flex: FlexProp(direction: direction, flexChildShrink: shrink?.toString()),
          ),
        ),
      );

  QWidget text(int chars, {String? softWrap}) => QText(
        pseudoState: QPseudoState(
          normal: QPseudoStateStyle(
            content: List.filled(chars, 'x').join().replaceAllMapped(
                  RegExp(r'x{10}'),
                  (m) => 'xxxxxxxxx ', // a break opportunity every 10th character
                ),
            textStyle: QTextStyle(fontSize: '10px', softWrap: softWrap),
          ),
        ),
      );

  // An item that holds text, sized by its content: the title block of a header.
  QWidget textBlock(String key, int chars, {int? shrink, String? softWrap}) => QContainer(
        key: Key(key),
        children: [text(chars, softWrap: softWrap)],
        pseudoState: box(shrink: shrink),
      );

  // A box with a declared size: it keeps it.
  QWidget fixed(String key, double w) => QContainer(
        key: Key(key),
        children: const [],
        pseudoState: box(width: '${w}px', height: '40px'),
      );

  Widget host(QWidget child, {double width = 1000}) => MaterialApp(
        home: Scaffold(
          body: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(width: width, child: child),
          ),
        ),
      );

  QWidget row(List<QWidget> children) => QContainer(
        children: children,
        pseudoState: box(
          width: '100%',
          direction: 'Horizontal',
          display: 'flex',
        ),
      );

  Future<void> pump(WidgetTester tester, QWidget child, {double width = 1000}) async {
    tester.view.physicalSize = const Size(1200, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(host(child, width: width));
  }

  testWidgets('a text block gives up width to a sibling that cannot, instead of pushing it off',
      (tester) async {
    await pump(tester, row([textBlock('title', 100), fixed('button', 270)]));
    expect(tester.takeException(), isNull); // used to overflow by 270px
    expect(tester.getSize(find.byKey(const Key('button'))).width, 270);
    final title = tester.getSize(find.byKey(const Key('title')));
    expect(title.width, lessThanOrEqualTo(730));
    expect(title.height, greaterThan(20)); // wrapped onto more than one line
    expect(tester.getTopLeft(find.byKey(const Key('button'))).dx, lessThanOrEqualTo(730));
  });

  testWidgets('a row that fits is left exactly as it was', (tester) async {
    await pump(tester, row([textBlock('title', 50), fixed('button', 270)]));
    expect(tester.takeException(), isNull);
    expect(tester.getSize(find.byKey(const Key('title'))).width, 500);
    expect(tester.getSize(find.byKey(const Key('title'))).height, lessThan(20)); // one line
    expect(tester.getTopLeft(find.byKey(const Key('button'))).dx, 500);
  });

  testWidgets('two text blocks shrink in proportion to the width they asked for', (tester) async {
    await pump(tester, row([textBlock('a', 90), textBlock('b', 60)]));
    expect(tester.takeException(), isNull);
    final a = tester.getSize(find.byKey(const Key('a'))).width;
    final b = tester.getSize(find.byKey(const Key('b'))).width;
    expect(a + b, lessThanOrEqualTo(1000));
    expect(a, greaterThan(b)); // the longer text keeps the larger share
  });

  testWidgets('an item marked flex-shrink: 0 is never shrunk', (tester) async {
    await pump(tester, row([textBlock('title', 100, shrink: 0), fixed('button', 270)]));
    // Nothing may shrink, so the row overflows exactly as before.
    final error = tester.takeException();
    expect(error, isNotNull);
    expect(error.toString(), contains('overflowed'));
    expect(tester.getSize(find.byKey(const Key('title'))).width, 1000);
  });

  testWidgets('text that is not allowed to wrap is not shrunk', (tester) async {
    await pump(tester, row([textBlock('title', 100, softWrap: 'false'), fixed('button', 270)]));
    final error = tester.takeException();
    expect(error, isNotNull);
    expect(error.toString(), contains('overflowed'));
  });

  testWidgets('a single word is never broken to make room (CSS overflows instead)', (tester) async {
    // 100 characters and no space: nowhere to break except inside the word.
    final word = QContainer(
      key: const Key('word'),
      children: [
        QText(
          pseudoState: QPseudoState(
            normal: QPseudoStateStyle(
              content: List.filled(100, 'x').join(),
              textStyle: QTextStyle(fontSize: '10px'),
            ),
          ),
        ),
      ],
      pseudoState: box(),
    );
    await pump(tester, row([word, fixed('button', 270)]));
    final error = tester.takeException();
    expect(error, isNotNull); // overflows, as the browser does
    expect(error.toString(), contains('overflowed'));
    // One line, not a column of broken fragments.
    expect(tester.getSize(find.byKey(const Key('word'))).height, lessThan(20));
  });

  testWidgets('a fixed-size item is not shrunk even when the row overflows', (tester) async {
    await pump(tester, row([fixed('a', 700), fixed('b', 500)]));
    final error = tester.takeException();
    expect(error, isNotNull);
    expect(tester.getSize(find.byKey(const Key('a'))).width, 700);
    expect(tester.getSize(find.byKey(const Key('b'))).width, 500);
  });

  // Store builder Audit Log filters: a 325px search box and two 120px dropdowns in a row that is
  // 18px too narrow at 1024px. The browser shrinks all three; Flutter overflowed the last one.
  QWidget dropdown() => QDropdown(
        items: const ['All', 'Create'],
        pseudoState: QPseudoState(
          normal: QPseudoStateStyle(
            dimension: QDimension(width: '100%', height: '34px', overflowType: 'visible'),
            qDropdownConfig: QDropdownConfig(
              hintText: 'All',
              style: QTextStyle(fontSize: '10px'),
              hintStyle: QTextStyle(fontSize: '10px'),
            ),
          ),
        ),
      );

  // A fixed-width wrapper around a field, as the CMS nests it: wrapper > 100% column > field.
  QWidget fieldBox(String key, double w) => QContainer(
        key: Key(key),
        children: [
          QContainer(
            pseudoState: box(width: '100%'),
            children: [dropdown()],
          ),
        ],
        pseudoState: box(width: '${w}px'),
      );

  testWidgets('fixed-width boxes that hold a dropdown share a row that is too narrow', (tester) async {
    await pump(tester, row([fieldBox('search', 325), fieldBox('a', 120), fieldBox('b', 120)]), width: 500);
    expect(tester.takeException(), isNull); // 565px of boxes in 500px used to overflow
    final search = tester.getSize(find.byKey(const Key('search'))).width;
    final a = tester.getSize(find.byKey(const Key('a'))).width;
    final b = tester.getSize(find.byKey(const Key('b'))).width;
    expect(search + a + b, lessThanOrEqualTo(500 + 0.5));
    expect(search, lessThan(325));
    expect(a, lessThan(120));
    expect(search, greaterThan(a)); // in proportion to the width each asked for
    expect(a, closeTo(b, 0.5));
  });

  testWidgets('boxes that hold a dropdown keep their declared width when the row fits', (tester) async {
    await pump(tester, row([fieldBox('search', 325), fieldBox('a', 120), fieldBox('b', 120)]));
    expect(tester.takeException(), isNull);
    expect(tester.getSize(find.byKey(const Key('search'))).width, 325);
    expect(tester.getSize(find.byKey(const Key('a'))).width, 120);
    expect(tester.getSize(find.byKey(const Key('b'))).width, 120);
  });

  testWidgets('a fixed-width box with a dropdown next to a fixed box without one: only the dropdown box gives', (tester) async {
    await pump(tester, row([fieldBox('field', 325), fixed('button', 270)]), width: 500);
    expect(tester.takeException(), isNull);
    expect(tester.getSize(find.byKey(const Key('button'))).width, 270);
    expect(tester.getSize(find.byKey(const Key('field'))).width, lessThanOrEqualTo(230 + 0.5));
  });

  testWidgets('a field box marked flex-shrink: 0 keeps its width and the others give instead', (tester) async {
    final pinned = QContainer(
      key: const Key('pinned'),
      children: [dropdown()],
      pseudoState: box(width: '325px', shrink: 0),
    );
    await pump(tester, row([pinned, fieldBox('a', 120)]), width: 400);
    expect(tester.takeException(), isNull);
    expect(tester.getSize(find.byKey(const Key('pinned'))).width, 325);
    expect(tester.getSize(find.byKey(const Key('a'))).width, lessThanOrEqualTo(75 + 0.5));
  });

  testWidgets('two pinned field boxes that do not fit still overflow, as in the browser', (tester) async {
    QWidget pinned(String key) => QContainer(
          key: Key(key),
          children: [dropdown()],
          pseudoState: box(width: '325px', shrink: 0),
        );
    await pump(tester, row([pinned('a'), pinned('b')]), width: 500);
    final error = tester.takeException();
    expect(error, isNotNull);
    expect(error.toString(), contains('overflowed'));
    expect(tester.getSize(find.byKey(const Key('a'))).width, 325);
  });
}
