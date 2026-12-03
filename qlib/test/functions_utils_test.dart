import 'package:flutter_test/flutter_test.dart';
import 'package:qlib/qlib.dart' hide contains;

void main() {
  group('charAt (JS semantics)', () {
    test('in range, string and numeric indexes', () {
      expect(charAt('hello', 1), 'e');
      expect(charAt('hello', '3'), 'l');
      expect(charAt('hello', 2.0), 'l'); // a double state used to fall back to 0
      expect(charAt('hello', '1.9'), 'e'); // truncated like JS
    });
    test('missing / non-numeric / NaN index is 0', () {
      expect(charAt('hello', null), 'h');
      expect(charAt('hello', 'abc'), 'h');
      expect(charAt('hello', double.nan), 'h');
    });
    test('out of range, negative, infinite and null data give empty', () {
      expect(charAt('hello', 99), '');
      expect(charAt('hello', -1), '');
      expect(charAt('hello', double.infinity), '');
      expect(charAt(null, 0), '');
    });
    test('data that is not a string is stringified', () {
      expect(charAt(12345, 2), '3');
    });
  });

  group('charCodeAt (-1 where JS gives NaN)', () {
    test('values', () {
      expect(charCodeAt('A', 0), 65);
      expect(charCodeAt('hello', 1.0), 101);
      expect(charCodeAt('hello', '4.7'), 111);
    });
    test('no code unit gives -1', () {
      expect(charCodeAt('A', 2), -1);
      expect(charCodeAt('A', -1), -1);
      expect(charCodeAt('A', double.infinity), -1);
      expect(charCodeAt(null, 0), -1);
    });
  });

  group('differenceInDays (React direction: value - data, floored)', () {
    test('the React doc example is 9, and reversing flips the sign', () {
      expect(differenceInDays('2026-03-01', '2026-03-10'), 9);
      expect(differenceInDays('2026-03-10', '2026-03-01'), -9);
      expect(differenceInDays('2026-03-05', '2026-03-05'), 0);
    });
    test('floors like Math.floor, including negative partial days', () {
      expect(differenceInDays('2026-03-01T00:00:00Z', '2026-03-01T23:00:00Z'), 0);
      expect(differenceInDays('2026-03-01T00:00:00Z', '2026-03-02T01:00:00Z'), 1);
      expect(differenceInDays('2026-03-02T00:00:00Z', '2026-03-01T23:00:00Z'), -1);
    });
    test('date-only spans are exact across the US DST change (8 Mar 2026)', () {
      expect(differenceInDays('2026-03-07', '2026-03-10'), 3);
      expect(differenceInDays('2026-03-01', '2026-03-31'), 30);
      expect(differenceInDays('2026-10-31', '2026-11-02'), 2); // and the autumn change
    });
    test('DateTime and epoch inputs still work', () {
      expect(differenceInDays(DateTime.utc(2026, 1, 1), DateTime.utc(2026, 1, 4)), 3);
    });
  });

  group("caseSensitiveCheck (CMS case_sensitive_check)", () {
    test("true only for exactly equal text, case included", () {
      expect(caseSensitiveCheck("Hello", "Hello"), isTrue);
      expect(caseSensitiveCheck("Hello", "hello"), isFalse);
      expect(caseSensitiveCheck("Hello", "HELLO"), isFalse);
      expect(caseSensitiveCheck("Hello", "Hello "), isFalse);
      expect(caseSensitiveCheck("", ""), isTrue);
    });
    test("compares as text, so a number matches its string", () {
      expect(caseSensitiveCheck(5, "5"), isTrue);
      expect(caseSensitiveCheck(5, 5), isTrue);
      expect(caseSensitiveCheck(5, "05"), isFalse);
    });
    test("null equals only null; a missing operand compares against null", () {
      expect(caseSensitiveCheck(null, null), isTrue);
      expect(caseSensitiveCheck(null, ""), isFalse);
      expect(caseSensitiveCheck("a", null), isFalse);
      expect(caseSensitiveCheck("a"), isFalse);
      expect(caseSensitiveCheck(null), isTrue);
    });
  });
}
