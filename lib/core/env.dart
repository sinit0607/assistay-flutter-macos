/// The variables of the project's active CMS environment.
///
/// Written by the exporter (parser/Flutter/flutter_env.js). The environment the CMS marks as
/// active is the only one in the app; a project without one has none, and every variable reads
/// as null.
class Env {
  const Env._();

  /// The active environment's name ('' when the project has none).
  static const String environment = '';

  /// Its variables.
  static const Map<String, String> variables = {};

  /// The value of [key]; null when the environment has no such variable.
  static String? value(String key) => variables[key];
}
