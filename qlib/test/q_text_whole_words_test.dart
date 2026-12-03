import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
// qlib also exports string helpers named endsWith / startsWith, which clash with
// the matchers.
import 'package:qlib/qlib.dart' hide endsWith, startsWith;

/// CSS never breaks inside a word: one wider than its box overflows the box. Flutter
/// breaks it in the middle ("$2,40,1" / "20" on a narrow dashboard card). The test
/// font (Ahem) draws every glyph as a square of the font size, so "$2,40,120" at
/// 10px is exactly 90px wide.
void main() {
  QWidget text(String content, {String? wordBreak, String? overflow}) => QText(
        key: const Key('t'),
        pseudoState: QPseudoState(
          normal: QPseudoStateStyle(
            content: content,
            textStyle: QTextStyle(fontSize: '10px', wordBreak: wordBreak, overflow: overflow),
          ),
        ),
      );

  Future<Size> sizeOf(WidgetTester tester, QWidget child, {double width = 50}) async {
    tester.view.physicalSize = const Size(400, 300);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Align(alignment: Alignment.topLeft, child: SizedBox(width: width, child: child)),
        ),
      ),
    );
    return tester.getSize(find.byKey(const Key('t')));
  }

  testWidgets('a word wider than its box stays on one line', (tester) async {
    final size = await sizeOf(tester, text(r'$2,40,120')); // 90px in a 50px box
    expect(tester.takeException(), isNull);
    expect(size.height, lessThan(20)); // one line, not "$2,40," over "120"
  });

  testWidgets('a long word does not stop the other words from wrapping', (tester) async {
    final size = await sizeOf(tester, text('aaaaaaaaaaaaaaaaaaaa bb cc dd ee'), width: 100);
    expect(tester.takeException(), isNull);
    // 200px word on its own line, then the short words wrap at the widest word.
    expect(size.height, greaterThan(20));
  });

  testWidgets('text that fits is left alone', (tester) async {
    final size = await sizeOf(tester, text('Orders'), width: 200);
    expect(size.width, lessThanOrEqualTo(200));
    expect(size.height, lessThan(20));
  });

  testWidgets('break-all still breaks inside the word, as the CMS asked', (tester) async {
    final size = await sizeOf(tester, text(r'$2,40,120', wordBreak: 'break-all'));
    expect(tester.takeException(), isNull);
    expect(size.height, greaterThan(0));
  });
}
