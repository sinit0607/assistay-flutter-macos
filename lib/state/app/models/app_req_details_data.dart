class AppReqDetailsData {
  final Object? rawValue;
  final Map<String, dynamic> data;

  static const empty = AppReqDetailsData();

  const AppReqDetailsData([this.rawValue, this.data = const <String, dynamic>{}]);

  factory AppReqDetailsData.fromValue(Object? value) {
    if (value is Map<String, dynamic>) {
      return AppReqDetailsData(value, value);
    } else if (value is Map) {
      return AppReqDetailsData(value, Map<String, dynamic>.from(value));
    } else {
      return AppReqDetailsData(value, const <String, dynamic>{});
    }
  }

  factory AppReqDetailsData.fromJson(Map<String, dynamic> json) => AppReqDetailsData(json, json);

  static AppReqDetailsData fromJsonValue(Object? value) {
    if (value is AppReqDetailsData) return value;
    if (value is Map<String, dynamic>) return AppReqDetailsData(value, value);
    if (value is Map) return AppReqDetailsData(value, Map<String, dynamic>.from(value));
    if (value is List && value.isNotEmpty) return AppReqDetailsData.fromJsonValue(value.first);
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return AppReqDetailsData.fromJsonValue(converted);
        }
      } catch (_) {}
      return AppReqDetailsData(value, const <String, dynamic>{});
    }
    return AppReqDetailsData.empty;
  }

  static List<AppReqDetailsData> listFromJsonValue(Object? value) {
    if (value is List) return value.map(AppReqDetailsData.fromJsonValue).toList();
    if (value is Map) return [AppReqDetailsData.fromJsonValue(value)];
    if (value != null) return [AppReqDetailsData.fromJsonValue(value)];
    return const <AppReqDetailsData>[];
  }

  Object? toJson() => rawValue is Map ? data : (rawValue ?? data);

  @override
  String toString() => (rawValue ?? data).toString();

  /// Read by qlib's qIsUnset: true when nothing was ever assigned.
  bool qIsEmpty() => rawValue == null && data.isEmpty;

  AppReqDetailsData copyWith() => this;

  dynamic operator [](Object? key) => data[key?.toString()];
}
