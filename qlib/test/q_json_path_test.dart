import 'package:flutter_test/flutter_test.dart';
// qlib also exports string helpers named endsWith / startsWith, which clash with
// the matchers.
import 'package:qlib/qlib.dart' hide endsWith, startsWith;

class _Model {
  dynamic operator [](Object? key) => key == 'title' ? 'T' : null;
}

void main() {
  test('reads nested maps and lists', () {
    final body = {
      'data': {
        'items': [
          {'name': 'a'},
          {'name': 'b'},
        ],
      },
    };
    expect(qJsonPath(body, const ['data', 'items', 1, 'name']), 'b');
    expect(qJsonPath(body, const ['data']), isA<Map>());
  });

  test('a missing key or a null on the way is null', () {
    expect(qJsonPath({'a': null}, const ['a', 'b']), isNull);
    expect(qJsonPath({'a': 1}, const ['x', 'y']), isNull);
    expect(qJsonPath(null, const ['a']), isNull);
  });

  test('a list asked for a text key is null, not a TypeError (the Return Orders crash)', () {
    final response = {'data': [{'id': 1}]};
    expect(qJsonPath(response, const ['data', 'summary']), isNull);
    expect(qJsonPath(response, const ['data', 'summary', 'total']), isNull);
  });

  test('a string asked for a text key is null', () {
    expect(qJsonPath({'a': 'text'}, const ['a', 'b']), isNull);
  });

  test('an index past the end is null', () {
    expect(qJsonPath({'a': [1]}, const ['a', 5]), isNull);
  });

  test('objects with their own operator [] still work', () {
    expect(qJsonPath({'m': _Model()}, const ['m', 'title']), 'T');
    expect(qJsonPath({'m': _Model()}, const ['m', 'other']), isNull);
  });
}
