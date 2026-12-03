import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
// qlib also exports string helpers named endsWith / startsWith, which clash with the matchers.
import 'package:qlib/qlib.dart' hide endsWith, startsWith;

/// Project 847 Vendors: the page-size dropdown has `width: auto`. It showed no hint and, after a choice,
/// no value either - an empty box with a chevron - while the same dropdown with `width: 100%` on
/// Customers showed "Show". The text was there (the accessibility tree held "15") but had no room.
void main() {
  QDropdown dropdown({String width = 'auto', String? selected, bool noItems = false}) => QDropdown(
        items: noItems ? const <String>[] : const ['10', '15', '20', '25'],
        pseudoState: QPseudoState(
          normal: QPseudoStateStyle(
            dimension: QDimension(width: width, height: '34px', overflowType: 'visible'),
            spacing: QSpacing(paddingLeft: '10px', paddingRight: '10px'),
            qDropdownConfig: QDropdownConfig(
              hintText: 'Show',
              selectedValue: selected,
              style: QTextStyle(fontSize: '11px', color: '#FFFFFFFF'),
              hintStyle: QTextStyle(fontSize: '11px', color: '#FF888888'),
            ),
          ),
        ),
      );

  QPseudoState box(String width, {String direction = 'Vertical', String? main}) => QPseudoState(
        normal: QPseudoStateStyle(
          dimension: QDimension(width: width, height: 'auto', overflowType: 'visible'),
          layout: QLayout(
            displayType: 'flex',
            flex: FlexProp(direction: direction, mainAxisAlignment: main, flexChildGrow: '0', flexChildShrink: '1'),
          ),
        ),
      );

  // The page's own nesting: an 80px row, holding a 100% column, holding an 80px wrapper, holding the dropdown.
  Widget page(QDropdown d) => MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 1000,
            child: QContainer(
              pseudoState: box('1000px', direction: 'Horizontal', main: 'end'),
              children: [
                QContainer(
                  pseudoState: box('80px', direction: 'Horizontal', main: 'end'),
                  children: [
                    QContainer(
                      pseudoState: box('100%'),
                      children: [
                        QFlex(pseudoState: box('80px'), children: [d]),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );

  testWidgets('an auto-width dropdown gives its hint real room', (tester) async {
    await tester.pumpWidget(page(dropdown(noItems: true)));
    await tester.pump();

    expect(find.text('Show'), findsOneWidget);
    final hint = tester.getSize(find.text('Show'));
    final field = tester.getSize(find.byType(QDropdown));
    // 80px box - 10px padding each side - the 16px chevron leaves 44px: exactly four 11px glyphs (Ahem).
    expect(field.width, 80);
    expect(hint.width, 44, reason: 'the whole hint, not an ellipsis');
    // the text starts at the CMS padding (10px), not 26px in
    expect(tester.getRect(find.text('Show')).left - tester.getRect(find.byType(QDropdown)).left, 10);
  });

  testWidgets('an auto-width dropdown shows the selected value', (tester) async {
    await tester.pumpWidget(page(dropdown(selected: '15')));
    await tester.pump();

    expect(find.text('15'), findsOneWidget);
    expect(tester.getSize(find.text('15')).width, 22, reason: 'both characters of the value');
  });

  testWidgets('a 100% dropdown still shows its hint', (tester) async {
    await tester.pumpWidget(page(dropdown(width: '100%', noItems: true)));
    await tester.pump();

    // a width that was always explicit keeps its layout
    expect(tester.getSize(find.text('Show')).width, 44);
    expect(tester.getRect(find.text('Show')).left - tester.getRect(find.byType(QDropdown)).left, 10);
  });
}
