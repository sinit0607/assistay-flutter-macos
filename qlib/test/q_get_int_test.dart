import 'package:flutter_test/flutter_test.dart';
import 'package:qlib/qlib.dart' hide endsWith, startsWith;

// 847 Customers: the Next button sets pagination.page from `add(page, 1)`. The CMS math
// functions return doubles, the generated code is `getInt("${add(page, 1)}")`, and "4.0" was
// not an int, so the page fell back to 0 ("Showing -4-0 of 38", no page selected).
void main() {
  test('a whole number written as a double is that int', () {
    expect(getInt('4.0'), 4);
    expect(getInt(' 4.0 '), 4);
    expect(getInt('-2.0'), -2);
    expect(getInt('1e3'), 1000);
  });

  test('plain ints are unchanged', () {
    expect(getInt('4'), 4);
    expect(getInt(' 12 '), 12);
    expect(getInt('-7'), -7);
    expect(getInt('0'), 0);
  });

  test('anything that is not a whole number stays null', () {
    expect(getInt(null), isNull);
    expect(getInt(''), isNull);
    expect(getInt('abc'), isNull);
    expect(getInt('4.5'), isNull);
    expect(getInt('NaN'), isNull);
    expect(getInt('Infinity'), isNull);
  });

  test('the generated Next expression yields the next page', () {
    // add(convertToDouble(page), 1) as 847 Customers emits it, then getInt(.. .toString())
    expect(getInt(add(convertToDouble(3), 1).toString()), 4);
    expect(getInt(subtract(convertToDouble(3), 1).toString()), 2);
  });
}
