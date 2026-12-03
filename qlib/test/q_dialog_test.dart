import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qlib/qlib.dart';

/// Alert Dialog (CMS `show_alert_dialog`): how QDialog reads its options.
void main() {
  const presets = <String, QDialogAnimationKind>{
    'Easing — Ease': QDialogAnimationKind.easing,
    'Easing — Ease In': QDialogAnimationKind.easing,
    'Easing — Ease Out': QDialogAnimationKind.easing,
    'Easing — Ease In Out': QDialogAnimationKind.easing,
    'Easing — Linear': QDialogAnimationKind.easing,
    'Easing — Spring': QDialogAnimationKind.easing,
    'Fade — Fade': QDialogAnimationKind.fade,
    'Fade — Fade In': QDialogAnimationKind.fadeIn,
    'Fade — Fade Out': QDialogAnimationKind.fadeOut,
    'Slide — Slide Up': QDialogAnimationKind.slideUp,
    'Slide — Slide Down': QDialogAnimationKind.slideDown,
    'Slide — Slide Left': QDialogAnimationKind.slideLeft,
    'Slide — Slide Right': QDialogAnimationKind.slideRight,
    'Scale — Scale In': QDialogAnimationKind.scaleIn,
    'Scale — Scale Out': QDialogAnimationKind.scaleOut,
    'Scale — Scale Center': QDialogAnimationKind.scaleCenter,
    'Bounce — Bounce In': QDialogAnimationKind.bounceIn,
    'Bounce — Bounce Out': QDialogAnimationKind.bounceOut,
    'Flip — Flip X': QDialogAnimationKind.flipX,
    'Flip — Flip Y': QDialogAnimationKind.flipY,
    'Rotate — Rotate In': QDialogAnimationKind.rotateIn,
    'Rotate — Rotate Out': QDialogAnimationKind.rotateOut,
  };

  group('qDialogAnimationFor', () {
    test('maps every CMS preset label', () {
      presets.forEach((label, kind) {
        expect(qDialogAnimationFor(label)?.kind, kind, reason: label);
      });
    });
    test('accepts snake_case keys, ignores case and punctuation', () {
      expect(qDialogAnimationFor('slide_up')?.kind, QDialogAnimationKind.slideUp);
      expect(qDialogAnimationFor('FLIP-X')?.kind, QDialogAnimationKind.flipX);
      expect(qDialogAnimationFor('ease_in_out')?.curve, Curves.easeInOut);
    });
    test('easing presets pick the matching curve', () {
      expect(qDialogAnimationFor('Easing — Ease In')?.curve, Curves.easeIn);
      expect(qDialogAnimationFor('Easing — Ease Out')?.curve, Curves.easeOut);
      expect(qDialogAnimationFor('Easing — Linear')?.curve, Curves.linear);
      expect(qDialogAnimationFor('Easing — Spring')?.curve, Curves.elasticOut);
      expect(qDialogAnimationFor('Easing — Ease')?.curve, Curves.ease);
    });
    test('empty or unknown is null (plain fade)', () {
      expect(qDialogAnimationFor(''), isNull);
      expect(qDialogAnimationFor(null), isNull);
      expect(qDialogAnimationFor('Wobble'), isNull);
    });
  });

  group('colour, scrim and length', () {
    test('qDialogColor reads #AARRGGBB like the rest of qlib', () {
      expect(qDialogColor('#FF7D2424'), const Color(0xFF7D2424));
      expect(qDialogColor('#7D2424'), const Color(0xFF7D2424));
      expect(qDialogColor('#fff'), const Color(0xFFFFFFFF));
      expect(qDialogColor('nope'), isNull);
      expect(qDialogColor(null), isNull);
    });
    test('scrim: default black 40%, CMS colour, opacity replaces alpha', () {
      expect(qDialogScrim(null), Colors.black.withValues(alpha: 0.4));
      expect(qDialogScrim(const QDialogPlatformStyle(backdropColor: '#FF7D2424')),
          const Color(0xFF7D2424));
      final s = qDialogScrim(const QDialogPlatformStyle(
          backdropColor: '#FF7D2424', backdropOpacity: 0.2));
      expect(s.a, closeTo(0.2, 0.01));
      expect((s.r * 255).round(), 0x7D);
      expect(qDialogScrim(const QDialogPlatformStyle(backdropOpacity: 0.5)).a,
          closeTo(0.5, 0.01));
    });
    test('QDialogLength resolves px, vh, vw and %', () {
      expect(const QDialogLength(600).resolve(1000), 600);
      expect(const QDialogLength(85, 'vh').resolve(800), 680);
      expect(const QDialogLength(50, 'vw').resolve(400), 200);
      expect(const QDialogLength(25, '%').resolve(400), 100);
    });
  });

  group('QDialog.show', () {
    Future<BuildContext> pumpApp(WidgetTester tester) async {
      late BuildContext ctx;
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: Builder(builder: (c) {
            ctx = c;
            return const SizedBox();
          }),
        ),
      ));
      return ctx;
    }

    const view =
        SizedBox(key: Key('view'), width: 50, height: 50, child: Text('hi'));

    Future<void> open(WidgetTester tester, void Function() show) async {
      show();
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('view')), findsOneWidget);
    }

    // The default dialog is development_flutter's (2026-11): no close button, a tap
    // outside closes it. The CMS Alert Dialog options switch to the configurable one.
    testWidgets('no options: the default dialog, closed by a tap outside',
        (tester) async {
      final ctx = await pumpApp(tester);
      await open(tester, () => QDialog.show(ctx, view));
      expect(find.byIcon(Icons.close), findsNothing);
      await tester.tapAt(const Offset(5, 5));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('view')), findsNothing);
    });

    testWidgets('alignment alone keeps the default dialog and places it; dismiss closes it',
        (tester) async {
      final ctx = await pumpApp(tester);
      await open(tester, () => QDialog.show(ctx, view, alignment: Alignment.topLeft));
      expect(find.byIcon(Icons.close), findsNothing);
      final screen = tester.getSize(find.byType(Scaffold));
      final topLeft = tester.getTopLeft(find.byKey(const Key('view')));
      expect(topLeft.dx, lessThan(screen.width / 4));
      expect(topLeft.dy, lessThan(screen.height / 4));
      QDialog.dismiss(ctx);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('view')), findsNothing);
    });

    testWidgets('configured: closes on outside tap and on ESC by default',
        (tester) async {
      final ctx = await pumpApp(tester);
      await open(tester, () => QDialog.show(ctx, view, showCloseButton: false));
      expect(find.byIcon(Icons.close), findsNothing);
      await tester.tapAt(const Offset(5, 5));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('view')), findsNothing);

      await open(tester, () => QDialog.show(ctx, view, showCloseButton: false));
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('view')), findsNothing);
    });

    testWidgets('nonDismissible: neither outside tap nor ESC closes it',
        (tester) async {
      final ctx = await pumpApp(tester);
      await open(tester,
          () => QDialog.show(ctx, view, nonDismissible: true, showCloseButton: false));
      await tester.tapAt(const Offset(5, 5));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('view')), findsOneWidget);
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('view')), findsOneWidget);
      QDialog.dismiss(ctx);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('view')), findsNothing);
    });

    testWidgets('barrierDismissible false blocks only the outside tap',
        (tester) async {
      final ctx = await pumpApp(tester);
      await open(
          tester,
          () => QDialog.show(ctx, view,
              barrierDismissible: false, showCloseButton: false));
      await tester.tapAt(const Offset(5, 5));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('view')), findsOneWidget);
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('view')), findsNothing);
    });

    testWidgets('platform closeOnOutsideClick / closeOnEsc are honoured',
        (tester) async {
      final ctx = await pumpApp(tester);
      const noOutside = QDialogPlatformSettings(
          app: QDialogPlatformStyle(closeOnOutsideClick: false));
      await open(
          tester,
          () => QDialog.show(ctx, view,
              platform: noOutside, showCloseButton: false));
      await tester.tapAt(const Offset(5, 5));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('view')), findsOneWidget);
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('view')), findsNothing);

      const noEsc =
          QDialogPlatformSettings(app: QDialogPlatformStyle(closeOnEsc: false));
      await open(tester,
          () => QDialog.show(ctx, view, platform: noEsc, showCloseButton: false));
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('view')), findsOneWidget);
      await tester.tapAt(const Offset(5, 5));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('view')), findsNothing);
    });

    testWidgets('width, height limit and radius apply; alignment and offset place it',
        (tester) async {
      final ctx = await pumpApp(tester);
      const settings = QDialogPlatformSettings(
        app: QDialogPlatformStyle(
          width: QDialogLength(300),
          maxHeight: QDialogLength(50, 'vh'),
          borderRadius: 20,
        ),
      );
      await open(
          tester,
          () => QDialog.show(
                ctx,
                const SizedBox(key: Key('view'), height: 9999),
                platform: settings,
                showCloseButton: false,
                alignment: Alignment.topCenter,
                offset: const QDialogOffset(top: QDialogLength(40)),
              ));
      final size = tester.getSize(find.byKey(const Key('view')));
      expect(size.width, 300);
      expect(size.height, 300); // 50vh of the 600px test screen
      expect(find.byType(ClipRRect), findsOneWidget);
      final top = tester.getTopLeft(find.byKey(const Key('view')));
      expect(top.dy, closeTo(40 + MediaQuery.of(ctx).padding.top, 1));
      expect(tester.getCenter(find.byKey(const Key('view'))).dx, closeTo(400, 1));
    });

    for (final preset in presets.keys) {
      testWidgets('animation "$preset" opens and closes', (tester) async {
        final ctx = await pumpApp(tester);
        await open(
            tester,
            () => QDialog.show(ctx, view,
                animation: preset, showCloseButton: false));
        QDialog.dismiss(ctx);
        await tester.pumpAndSettle();
        expect(find.byKey(const Key('view')), findsNothing);
        expect(tester.takeException(), isNull);
      });
    }
  });
}
