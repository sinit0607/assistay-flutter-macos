import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
// qlib also exports string helpers named endsWith / startsWith, which clash with the matchers.
import 'package:qlib/qlib.dart' hide endsWith, startsWith;

// Project 847: the toast status icon is a 20x20 box with a transparent fill and a shadow colour
// whose offset, blur and spread are the text "null". The box showed as a solid black disc: Flutter
// paints a BoxShadow as a solid copy of the box under the fill, where CSS clips box-shadow inside
// the border box, so a shadow with no offset, blur or spread is invisible there.
void main() {
  Future<BoxDecoration> decorate(WidgetTester tester, QDecoration decoration) async {
    late BoxDecoration result;
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) {
            result = getDecoration(context: context, decoration: decoration);
            return const SizedBox();
          },
        ),
      ),
    );
    return result;
  }

  testWidgets('a shadow colour with "null" values draws no shadow', (tester) async {
    final out = await decorate(
      tester,
      QDecoration(
        shadowColor: '#FF000000',
        shadowBlurRadius: 'null',
        shadowSpreadRadius: 'null',
        shadowOffsetX: 'null',
        shadowOffsetY: 'null',
      ),
    );
    expect(out.boxShadow, isNull);
  });

  testWidgets('an explicit all-zero shadow draws no shadow', (tester) async {
    final out = await decorate(
      tester,
      QDecoration(shadowColor: '#FF000000', shadowBlurRadius: '0px', shadowSpreadRadius: '0px', shadowOffsetX: '0px', shadowOffsetY: '0px'),
    );
    expect(out.boxShadow, isNull);
  });

  testWidgets('a shadow with an offset, a blur or a spread is kept', (tester) async {
    final offset = await decorate(tester, QDecoration(shadowColor: '#FF000000', shadowOffsetY: '4px', shadowOffsetX: '0px'));
    expect(offset.boxShadow, hasLength(1));
    expect(offset.boxShadow!.single.offset, const Offset(0, 4));

    final glow = await decorate(
      tester,
      QDecoration(shadowColor: '#FF000000', shadowOffsetX: '0px', shadowOffsetY: '0px', shadowBlurRadius: '10px', shadowSpreadRadius: '2px'),
    );
    expect(glow.boxShadow, hasLength(1));
    expect(glow.boxShadow!.single.blurRadius, 10);
    expect(glow.boxShadow!.single.spreadRadius, 2);
  });

  testWidgets('no shadow fields means no shadow', (tester) async {
    final out = await decorate(tester, QDecoration());
    expect(out.boxShadow, isNull);
  });

  // 847 Segments: a box with `borderRadiusTopLeft: "auto"` threw "Unexpected null value" while it
  // was built (the radius was force-unwrapped) and the whole table was replaced by the red error widget.
  testWidgets('a corner radius of "auto" or text is no radius instead of an error', (tester) async {
    final out = await decorate(
      tester,
      QDecoration(
        borderRadiusTopLeft: 'auto',
        borderRadiusTopRight: 'null',
        borderRadiusBottomLeft: '6px',
        borderRadiusBottomRight: '100px',
      ),
    );
    final radius = out.borderRadius! as BorderRadius;
    expect(radius.topLeft, Radius.zero);
    expect(radius.topRight, Radius.zero);
    expect(radius.bottomLeft, const Radius.circular(6));
    expect(radius.bottomRight, const Radius.circular(100));
  });
}
