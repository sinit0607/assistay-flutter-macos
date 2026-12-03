class StaffRequestAcceptFileUploadedStatus {
  final Object? rawValue;
  final Map<String, dynamic> data;

  static const empty = StaffRequestAcceptFileUploadedStatus();

  const StaffRequestAcceptFileUploadedStatus([this.rawValue, this.data = const <String, dynamic>{}]);

  factory StaffRequestAcceptFileUploadedStatus.fromValue(Object? value) {
    if (value is Map<String, dynamic>) {
      return StaffRequestAcceptFileUploadedStatus(value, value);
    } else if (value is Map) {
      return StaffRequestAcceptFileUploadedStatus(value, Map<String, dynamic>.from(value));
    } else {
      return StaffRequestAcceptFileUploadedStatus(value, const <String, dynamic>{});
    }
  }

  factory StaffRequestAcceptFileUploadedStatus.fromJson(Map<String, dynamic> json) => StaffRequestAcceptFileUploadedStatus(json, json);

  static StaffRequestAcceptFileUploadedStatus fromJsonValue(Object? value) {
    if (value is StaffRequestAcceptFileUploadedStatus) return value;
    if (value is Map<String, dynamic>) return StaffRequestAcceptFileUploadedStatus(value, value);
    if (value is Map) return StaffRequestAcceptFileUploadedStatus(value, Map<String, dynamic>.from(value));
    if (value is List && value.isNotEmpty) return StaffRequestAcceptFileUploadedStatus.fromJsonValue(value.first);
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return StaffRequestAcceptFileUploadedStatus.fromJsonValue(converted);
        }
      } catch (_) {}
      return StaffRequestAcceptFileUploadedStatus(value, const <String, dynamic>{});
    }
    return StaffRequestAcceptFileUploadedStatus.empty;
  }

  static List<StaffRequestAcceptFileUploadedStatus> listFromJsonValue(Object? value) {
    if (value is List) return value.map(StaffRequestAcceptFileUploadedStatus.fromJsonValue).toList();
    if (value is Map) return [StaffRequestAcceptFileUploadedStatus.fromJsonValue(value)];
    if (value != null) return [StaffRequestAcceptFileUploadedStatus.fromJsonValue(value)];
    return const <StaffRequestAcceptFileUploadedStatus>[];
  }

  Object? toJson() => rawValue is Map ? data : (rawValue ?? data);

  @override
  String toString() => (rawValue ?? data).toString();

  /// Read by qlib's qIsUnset: true when nothing was ever assigned.
  bool qIsEmpty() => rawValue == null && data.isEmpty;

  StaffRequestAcceptFileUploadedStatus copyWith() => this;

  dynamic operator [](Object? key) => data[key?.toString()];
}
