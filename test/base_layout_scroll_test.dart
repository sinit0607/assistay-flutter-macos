import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuick_studio_export_flutter/presentation/layouts/base_layout/base_layout.dart';

/// The CMS page is a document (root canvas `height: auto`), so the shell has to
/// scroll when the page is taller than the screen. A Scaffold body is exactly the
/// viewport tall, so such a page used to overflow with nothing to scroll.
void main() {
  Future<void> pump(WidgetTester tester, Widget body) async {
    tester.view.physicalSize = const Size(400, 600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MaterialApp(home: BaseLayout(body: body)));
  }

  testWidgets('a page taller than the screen scrolls instead of overflowing', (tester) async {
    await pump(
      tester,
      Column(
        children: [
          Container(key: const Key('top'), height: 500, color: Colors.red),
          Container(key: const Key('bottom'), height: 500, color: Colors.blue),
        ],
      ),
    );
    expect(tester.takeException(), isNull); // used to overflow by 400px
    final scrollable = tester.state<ScrollableState>(find.byType(Scrollable));
    expect(scrollable.position.maxScrollExtent, greaterThan(300));
    expect(tester.getTopLeft(find.byKey(const Key('bottom'))).dy, 500);

    scrollable.position.jumpTo(scrollable.position.maxScrollExtent);
    await tester.pump();
    // The last element can now be brought into view.
    expect(tester.getBottomLeft(find.byKey(const Key('bottom'))).dy, lessThanOrEqualTo(600));
  });

  testWidgets('a short page still fills the screen and does not scroll', (tester) async {
    await pump(
      tester,
      Container(key: const Key('page'), color: Colors.green, child: const SizedBox(height: 100)),
    );
    expect(tester.takeException(), isNull);
    final scrollable = tester.state<ScrollableState>(find.byType(Scrollable));
    expect(scrollable.position.maxScrollExtent, 0);
    // The body keeps at least one viewport of height, so a page background or a
    // footer pinned to the bottom of a short page still reaches the bottom.
    expect(tester.getSize(find.byKey(const Key('page'))).height, 600);
  });
}
