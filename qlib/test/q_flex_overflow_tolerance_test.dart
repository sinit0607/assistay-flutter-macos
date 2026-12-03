import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qlib/src/q_flex/shrink_flex.dart';

// Project 847: the sidebar is a fixed-height (86vh) column whose items add up to 2.5px more than
// that, which CSS shows without a word. Flutter's debug build drew the striped overflow bar and
// logged an error on every page. Within a few pixels the children are painted as they are; a real
// overflow still gets the framework's report.
void main() {
  Widget column({required double itemHeight, int count = 2, Axis direction = Axis.vertical}) => MaterialApp(
        home: Align(
          alignment: Alignment.topLeft,
          child: SizedBox(
            width: direction == Axis.vertical ? 50 : 100,
            height: direction == Axis.vertical ? 100 : 50,
            child: ShrinkFlex(
              direction: direction,
              shrinkable: List.filled(count, false),
              children: [
                for (var i = 0; i < count; i++)
                  SizedBox(
                    width: direction == Axis.vertical ? 10 : itemHeight,
                    height: direction == Axis.vertical ? itemHeight : 10,
                  ),
              ],
            ),
          ),
        ),
      );

  testWidgets('a column 2.5px too tall paints without an overflow error', (tester) async {
    await tester.pumpWidget(column(itemHeight: 51.25)); // 2 x 51.25 = 102.5 in 100
    expect(tester.takeException(), isNull);
  });

  testWidgets('a row 2.5px too wide paints without an overflow error', (tester) async {
    await tester.pumpWidget(column(itemHeight: 51.25, direction: Axis.horizontal));
    expect(tester.takeException(), isNull);
  });

  testWidgets('the tolerance edge is inclusive, anything past it is still reported', (tester) async {
    await tester.pumpWidget(column(itemHeight: 52)); // exactly 4px over
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(column(itemHeight: 55)); // 10px over
    final error = tester.takeException();
    expect(error, isNotNull);
    expect(error.toString(), contains('overflowed by'));
  });

  testWidgets('a column that fits is unaffected', (tester) async {
    await tester.pumpWidget(column(itemHeight: 40));
    expect(tester.takeException(), isNull);
  });
}
