class AppEmptyObject {
  final Object? rawValue;
  final Map<String, dynamic> data;

  static const empty = AppEmptyObject();

  const AppEmptyObject([this.rawValue, this.data = const <String, dynamic>{}]);

  factory AppEmptyObject.fromValue(Object? value) {
    if (value is Map<String, dynamic>) {
      return AppEmptyObject(value, value);
    } else if (value is Map) {
      return AppEmptyObject(value, Map<String, dynamic>.from(value));
    } else {
      return AppEmptyObject(value, const <String, dynamic>{});
    }
  }

  factory AppEmptyObject.fromJson(Map<String, dynamic> json) => AppEmptyObject(json, json);

  static AppEmptyObject fromJsonValue(Object? value) {
    if (value is AppEmptyObject) return value;
    if (value is Map<String, dynamic>) return AppEmptyObject(value, value);
    if (value is Map) return AppEmptyObject(value, Map<String, dynamic>.from(value));
    if (value is List && value.isNotEmpty) return AppEmptyObject.fromJsonValue(value.first);
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return AppEmptyObject.fromJsonValue(converted);
        }
      } catch (_) {}
      return AppEmptyObject(value, const <String, dynamic>{});
    }
    return AppEmptyObject.empty;
  }

  static List<AppEmptyObject> listFromJsonValue(Object? value) {
    if (value is List) return value.map(AppEmptyObject.fromJsonValue).toList();
    if (value is Map) return [AppEmptyObject.fromJsonValue(value)];
    if (value != null) return [AppEmptyObject.fromJsonValue(value)];
    return const <AppEmptyObject>[];
  }

  Object? toJson() => rawValue is Map ? data : (rawValue ?? data);

  @override
  String toString() => (rawValue ?? data).toString();

  /// Read by qlib's qIsUnset: true when nothing was ever assigned.
  bool qIsEmpty() => rawValue == null && data.isEmpty;

  AppEmptyObject copyWith() => this;

  dynamic operator [](Object? key) => data[key?.toString()];
}
