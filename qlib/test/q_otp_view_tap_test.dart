import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
// qlib also exports string helpers named endsWith / startsWith, which clash with the matchers.
import 'package:qlib/qlib.dart' hide endsWith, startsWith;

/// Project 231 Log In, tested on a phone: after the PIN keyboard was dismissed (Back / Done) the first PIN box still
/// showed its cursor, and tapping it did not bring the keyboard back. The focused box draws its blinking cursor as a
/// 2dp bar stacked over the TextField at the box's exact centre; a tap on that bar hit the cursor, not the field, so
/// the field never asked for the keyboard. A tap one finger-width off-centre worked, which is why it looked random.
void main() {
  Widget otp() => MaterialApp(
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 360,
              child: QOtpView(
                otpConfig: QOtpConfig(otpLength: '6', otpFieldHeight: '48px', cursorWidth: '2'),
                pseudoState: QPseudoState(
                  normal: QPseudoStateStyle(dimension: QDimension(width: '100%', height: 'auto')),
                ),
              ),
            ),
          ),
        ),
      );

  // The TextField of box [index]; tester.tap taps its exact centre, where the cursor bar is drawn.
  Finder box(int index) => find.byType(TextField).at(index);

  testWidgets('a tap on the exact centre of the focused box reopens a dismissed keyboard', (tester) async {
    await tester.pumpWidget(otp());

    await tester.tap(box(0));
    await tester.pump();
    expect(tester.testTextInput.isVisible, isTrue, reason: 'tapping a box opens the keyboard');

    // Back / Done: the keyboard goes away, the box keeps focus (and so keeps drawing its cursor).
    tester.testTextInput.hide();
    await tester.pump();
    expect(tester.testTextInput.isVisible, isFalse);
    expect(tester.widget<TextField>(box(0)).focusNode!.hasFocus, isTrue);

    await tester.tap(box(0));
    await tester.pump();
    expect(tester.testTextInput.isVisible, isTrue, reason: 'the cursor bar swallowed the tap');
  });
}
