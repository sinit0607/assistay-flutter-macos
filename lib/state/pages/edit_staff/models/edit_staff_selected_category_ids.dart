class EditStaffSelectedCategoryIds {
  final Object? rawValue;
  final Map<String, dynamic> data;

  static const empty = EditStaffSelectedCategoryIds();

  const EditStaffSelectedCategoryIds([this.rawValue, this.data = const <String, dynamic>{}]);

  factory EditStaffSelectedCategoryIds.fromValue(Object? value) {
    if (value is Map<String, dynamic>) {
      return EditStaffSelectedCategoryIds(value, value);
    } else if (value is Map) {
      return EditStaffSelectedCategoryIds(value, Map<String, dynamic>.from(value));
    } else {
      return EditStaffSelectedCategoryIds(value, const <String, dynamic>{});
    }
  }

  factory EditStaffSelectedCategoryIds.fromJson(Map<String, dynamic> json) => EditStaffSelectedCategoryIds(json, json);

  static EditStaffSelectedCategoryIds fromJsonValue(Object? value) {
    if (value is EditStaffSelectedCategoryIds) return value;
    if (value is Map<String, dynamic>) return EditStaffSelectedCategoryIds(value, value);
    if (value is Map) return EditStaffSelectedCategoryIds(value, Map<String, dynamic>.from(value));
    if (value is List && value.isNotEmpty) return EditStaffSelectedCategoryIds.fromJsonValue(value.first);
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return EditStaffSelectedCategoryIds.fromJsonValue(converted);
        }
      } catch (_) {}
      return EditStaffSelectedCategoryIds(value, const <String, dynamic>{});
    }
    return EditStaffSelectedCategoryIds.empty;
  }

  static List<EditStaffSelectedCategoryIds> listFromJsonValue(Object? value) {
    if (value is List) return value.map(EditStaffSelectedCategoryIds.fromJsonValue).toList();
    if (value is Map) return [EditStaffSelectedCategoryIds.fromJsonValue(value)];
    if (value != null) return [EditStaffSelectedCategoryIds.fromJsonValue(value)];
    return const <EditStaffSelectedCategoryIds>[];
  }

  Object? toJson() => rawValue is Map ? data : (rawValue ?? data);

  @override
  String toString() => (rawValue ?? data).toString();

  /// Read by qlib's qIsUnset: true when nothing was ever assigned.
  bool qIsEmpty() => rawValue == null && data.isEmpty;

  EditStaffSelectedCategoryIds copyWith() => this;

  dynamic operator [](Object? key) => data[key?.toString()];
}
