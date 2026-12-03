import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qlib/qlib.dart' hide contains;

/// Semantic Announce (AC-001), native side. A real screen reader can only be
/// checked by ear, but everything qlib controls ends up in the message Flutter
/// posts on SystemChannels.accessibility — so capture that and assert on it.
void main() {
  late List<Map<Object?, Object?>> sent;

  setUp(() {
    final binding = TestWidgetsFlutterBinding.ensureInitialized();
    sent = [];
    binding.defaultBinaryMessenger.setMockDecodedMessageHandler<dynamic>(
      SystemChannels.accessibility,
      (message) async {
        sent.add((message as Map).cast<Object?, Object?>());
        return null;
      },
    );
  });

  tearDown(() {
    TestWidgetsFlutterBinding.ensureInitialized()
        .defaultBinaryMessenger
        .setMockDecodedMessageHandler<dynamic>(
            SystemChannels.accessibility, null);
  });

  Map<Object?, Object?> dataOf(Map<Object?, Object?> message) =>
      (message['data'] as Map).cast<Object?, Object?>();

  testWidgets('a polite announcement reaches the platform', (tester) async {
    final ok = await qSemanticAnnounce(message: 'Item added to cart');
    await tester.pump();

    expect(ok, isTrue);
    expect(sent, hasLength(1));
    expect(sent.single['type'], 'announce');
    expect(dataOf(sent.single)['message'], 'Item added to cart');
    // Flutter leaves the key out for polite, which is the platform default.
    expect(dataOf(sent.single).containsKey('assertiveness'), isFalse);
    expect(lastAnnouncement.value, 'Item added to cart');
  });

  testWidgets('assertive interrupts rather than queues', (tester) async {
    await qSemanticAnnounce(message: 'Payment failed', priority: 'assertive');
    await tester.pump();

    expect(dataOf(sent.single)['assertiveness'], Assertiveness.assertive.index);
  });

  testWidgets('auto reads the direction off the message itself',
      (tester) async {
    await qSemanticAnnounce(message: 'Order shipped');
    await qSemanticAnnounce(message: 'تم شحن الطلب'); // Arabic
    await tester.pump();

    expect(dataOf(sent[0])['textDirection'], TextDirection.ltr.index);
    expect(dataOf(sent[1])['textDirection'], TextDirection.rtl.index);
  });

  testWidgets('an explicit direction overrides what the text looks like',
      (tester) async {
    await qSemanticAnnounce(message: 'Order shipped', textDirection: 'rtl');
    await tester.pump();

    expect(dataOf(sent.single)['textDirection'], TextDirection.rtl.index);
  });

  testWidgets('a delayed announcement waits, then speaks', (tester) async {
    await qSemanticAnnounce(message: 'Saved', delayMs: 250);
    await tester.pump(const Duration(milliseconds: 100));
    expect(sent, isEmpty, reason: 'still inside the delay');

    await tester.pump(const Duration(milliseconds: 200));
    expect(dataOf(sent.single)['message'], 'Saved');
  });

  testWidgets('clearQueueFirst drops announcements still waiting',
      (tester) async {
    await qSemanticAnnounce(message: 'Loading products', delayMs: 500);
    await qSemanticAnnounce(message: 'Session expired', priority: 'assertive');
    await tester.pump(const Duration(milliseconds: 600));

    // The immediate one speaks straight away; the delayed one still follows.
    expect(sent.map((m) => dataOf(m)['message']),
        ['Session expired', 'Loading products'],
        reason: 'without the flag, the queued message still speaks');

    sent.clear();
    await qSemanticAnnounce(message: 'Loading products', delayMs: 500);
    await qSemanticAnnounce(
        message: 'Session expired', clearQueueFirst: true);
    await tester.pump(const Duration(milliseconds: 600));

    expect(sent.map((m) => dataOf(m)['message']), ['Session expired']);
  });

  testWidgets('an empty message announces nothing and reports why',
      (tester) async {
    String? error;
    final ok = await qSemanticAnnounce(message: '   ', onError: (e) => error = e);
    await tester.pump();

    expect(ok, isFalse);
    expect(sent, isEmpty);
    expect(error, contains('empty'));
  });
}
