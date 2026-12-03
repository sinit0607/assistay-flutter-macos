import 'package:flutter_test/flutter_test.dart';
import 'package:kuick_studio_export_flutter/core/env.dart';

// lib/core/env.dart is generated from the project's active CMS environment, so this only checks
// what holds for any project, with or without one.
void main() {
  test('a project without an active environment has no variables', () {
    if (Env.environment.isEmpty) expect(Env.variables, isEmpty);
  });

  test('a variable that does not exist is null', () {
    expect(Env.value('this-variable-does-not-exist'), isNull);
  });

  test('every variable reads back through value()', () {
    for (final entry in Env.variables.entries) {
      expect(Env.value(entry.key), entry.value);
    }
  });
}
