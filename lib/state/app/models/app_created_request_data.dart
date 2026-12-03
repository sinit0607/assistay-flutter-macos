class AppCreatedRequestData {
  final Object? rawValue;
  final Map<String, dynamic> data;

  static const empty = AppCreatedRequestData();

  const AppCreatedRequestData([this.rawValue, this.data = const <String, dynamic>{}]);

  factory AppCreatedRequestData.fromValue(Object? value) {
    if (value is Map<String, dynamic>) {
      return AppCreatedRequestData(value, value);
    } else if (value is Map) {
      return AppCreatedRequestData(value, Map<String, dynamic>.from(value));
    } else {
      return AppCreatedRequestData(value, const <String, dynamic>{});
    }
  }

  factory AppCreatedRequestData.fromJson(Map<String, dynamic> json) => AppCreatedRequestData(json, json);

  static AppCreatedRequestData fromJsonValue(Object? value) {
    if (value is AppCreatedRequestData) return value;
    if (value is Map<String, dynamic>) return AppCreatedRequestData(value, value);
    if (value is Map) return AppCreatedRequestData(value, Map<String, dynamic>.from(value));
    if (value is List && value.isNotEmpty) return AppCreatedRequestData.fromJsonValue(value.first);
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return AppCreatedRequestData.fromJsonValue(converted);
        }
      } catch (_) {}
      return AppCreatedRequestData(value, const <String, dynamic>{});
    }
    return AppCreatedRequestData.empty;
  }

  static List<AppCreatedRequestData> listFromJsonValue(Object? value) {
    if (value is List) return value.map(AppCreatedRequestData.fromJsonValue).toList();
    if (value is Map) return [AppCreatedRequestData.fromJsonValue(value)];
    if (value != null) return [AppCreatedRequestData.fromJsonValue(value)];
    return const <AppCreatedRequestData>[];
  }

  Object? toJson() => rawValue is Map ? data : (rawValue ?? data);

  @override
  String toString() => (rawValue ?? data).toString();

  /// Read by qlib's qIsUnset: true when nothing was ever assigned.
  bool qIsEmpty() => rawValue == null && data.isEmpty;

  AppCreatedRequestData copyWith() => this;

  dynamic operator [](Object? key) => data[key?.toString()];
}
