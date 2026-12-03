import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
// qlib also exports string helpers named endsWith / startsWith, which clash with
// the matchers this test uses.
import 'package:qlib/qlib.dart' hide endsWith, startsWith;

/// A toast given a CMS width used to wrap itself in its own LayoutBuilder forever
/// (the builder read `content` after it had been reassigned to the LayoutBuilder),
/// overflowing the stack the moment it was shown.
void main() {
  Future<void> showToast(WidgetTester tester, QToastWidth width) async {
    final style = QToastPlatformStyle(width: width);
    await tester.pumpWidget(
      MaterialApp(
        // Toasts live in one overlay above the navigator (app_main.hbs mounts it).
        builder: (context, child) => QToastOverlay(child: child!),
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => QToast.show(
                context,
                const Text('Saved'),
                autoDismiss: false,
                platform: QToastPlatformSettings(app: style, web: style, desktop: style),
              ),
              child: const Text('show'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('show'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
  }

  Finder sizedTo(double width) => find.ancestor(
        of: find.text('Saved'),
        matching: find.byWidgetPredicate((w) => w is SizedBox && w.width == width),
      );

  testWidgets('a toast with a fixed CMS width renders once at that width', (tester) async {
    await showToast(tester, const QToastWidth.px(300));
    expect(tester.takeException(), isNull);
    expect(find.text('Saved'), findsOneWidget);
    expect(sizedTo(300), findsOneWidget);
  });

  testWidgets('a toast that fills the width less an inset renders once', (tester) async {
    await showToast(tester, const QToastWidth.fill(inset: 16));
    expect(tester.takeException(), isNull);
    expect(find.text('Saved'), findsOneWidget);
    // Viewport (800) less the inset is the ceiling; the toast's own padding can
    // only make it narrower.
    expect(
      find.ancestor(
        of: find.text('Saved'),
        matching: find.byWidgetPredicate(
          (w) => w is SizedBox && w.width != null && w.width! > 0 && w.width! <= 784,
        ),
      ),
      findsOneWidget,
    );
  });
}
