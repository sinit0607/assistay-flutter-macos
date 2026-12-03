import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
// qlib also exports string helpers named endsWith / startsWith, which clash with the matchers.
import 'package:qlib/qlib.dart' hide endsWith, startsWith;

// Project 847: every toast has a 20px box whose only content is an SVG background image
// (success / warning / cross icon). A box could only paint a raster background, so the icon was
// missing. An SVG background is now laid under the children, clipped to the rounded corners.
void main() {
  final svg = base64Encode(
    utf8.encode('<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 10 10"><circle cx="5" cy="5" r="5" fill="#00BC7D"/></svg>'),
  );

  QPseudoState box({String? bgUrl, String size = '20px', String? padding, String? radius}) => QPseudoState(
        normal: QPseudoStateStyle(
          dimension: QDimension(width: size, height: size, overflowType: 'visible'),
          spacing: padding == null
              ? null
              : QSpacing(paddingLeft: padding, paddingRight: padding, paddingTop: padding, paddingBottom: padding),
          background: bgUrl == null ? null : QBackground(backgroundType: 'media', bgUrl: bgUrl, boxfit: 'cover'),
          decoration: radius == null
              ? null
              : QDecoration(
                  borderRadiusTopLeft: radius,
                  borderRadiusTopRight: radius,
                  borderRadiusBottomLeft: radius,
                  borderRadiusBottomRight: radius,
                ),
        ),
      );

  Future<void> show(WidgetTester tester, QPseudoState state, {List<QWidget> children = const []}) async {
    await tester.pumpWidget(
      MaterialApp(home: Align(alignment: Alignment.topLeft, child: QFlex(children: children, pseudoState: state))),
    );
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
    await tester.pump();
  }

  testWidgets('an SVG background (data uri) is drawn and the box keeps its size', (tester) async {
    await show(tester, box(bgUrl: 'data:image/svg+xml;base64,$svg', radius: '100px'));
    expect(find.byType(SvgPicture), findsOneWidget);
    expect(tester.getSize(find.byType(QFlex)), const Size(20, 20));
    expect(tester.getSize(find.byType(SvgPicture)), const Size(20, 20));
    expect(find.byType(ClipRRect), findsWidgets, reason: 'clipped to the rounded corners');
  });

  test('an SVG background url is loaded from the network, behind the children, ignoring pointers', () {
    // Not pumped: the test binding answers every request with a 400.
    final layer = buildSvgBackground(
      QBackground(backgroundType: 'media', bgUrl: 'https://example.invalid/icons/success-new.svg', boxfit: 'cover'),
      const BoxDecoration(),
    );
    expect(layer, isA<Positioned>());
    final ignore = (layer! as Positioned).child as IgnorePointer;
    final picture = ignore.child! as SvgPicture;
    expect(picture.bytesLoader, isA<SvgNetworkLoader>());
    expect(picture.fit, BoxFit.cover);
  });

  test('no layer for a missing, empty or raster background', () {
    expect(buildSvgBackground(null, const BoxDecoration()), isNull);
    expect(buildSvgBackground(QBackground(bgUrl: ''), const BoxDecoration()), isNull);
    expect(buildSvgBackground(QBackground(bgUrl: 'https://x/photo.png'), const BoxDecoration()), isNull);
  });

  test('a circle is clipped as a circle', () {
    final layer = buildSvgBackground(
      QBackground(bgUrl: 'data:image/svg+xml;base64,$svg'),
      const BoxDecoration(shape: BoxShape.circle),
    )!;
    expect(((layer as Positioned).child! as IgnorePointer).child, isA<ClipOval>());
  });

  testWidgets('the SVG covers the padding as a CSS background does', (tester) async {
    await show(tester, box(bgUrl: 'data:image/svg+xml;base64,$svg', size: '40px', padding: '10px'));
    expect(tester.getSize(find.byType(QFlex)), const Size(40, 40));
    expect(tester.getSize(find.byType(SvgPicture)), const Size(40, 40));
  });

  testWidgets('a box with no background, or a raster one, has no SVG layer', (tester) async {
    await show(tester, box());
    expect(find.byType(SvgPicture), findsNothing);
    const pixel =
        'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChwGA60e6kgAAAABJRU5ErkJggg==';
    await show(tester, box(bgUrl: pixel));
    expect(find.byType(SvgPicture), findsNothing);
  });

  test('which urls are SVG', () {
    expect(isSvgUrl('https://x/a/b.svg'), isTrue);
    expect(isSvgUrl('https://x/a/B.SVG?v=2#frag'), isTrue);
    expect(isSvgUrl('data:image/svg+xml;base64,AAAA'), isTrue);
    expect(isSvgUrl('https://x/a/b.png'), isFalse);
    expect(isSvgUrl('data:image/png;base64,AAAA'), isFalse);
  });
}
