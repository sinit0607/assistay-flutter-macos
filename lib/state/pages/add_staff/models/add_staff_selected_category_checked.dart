class AddStaffSelectedCategoryChecked {
  final Object? rawValue;
  final Map<String, dynamic> data;

  static const empty = AddStaffSelectedCategoryChecked();

  const AddStaffSelectedCategoryChecked([this.rawValue, this.data = const <String, dynamic>{}]);

  factory AddStaffSelectedCategoryChecked.fromValue(Object? value) {
    if (value is Map<String, dynamic>) {
      return AddStaffSelectedCategoryChecked(value, value);
    } else if (value is Map) {
      return AddStaffSelectedCategoryChecked(value, Map<String, dynamic>.from(value));
    } else {
      return AddStaffSelectedCategoryChecked(value, const <String, dynamic>{});
    }
  }

  factory AddStaffSelectedCategoryChecked.fromJson(Map<String, dynamic> json) => AddStaffSelectedCategoryChecked(json, json);

  static AddStaffSelectedCategoryChecked fromJsonValue(Object? value) {
    if (value is AddStaffSelectedCategoryChecked) return value;
    if (value is Map<String, dynamic>) return AddStaffSelectedCategoryChecked(value, value);
    if (value is Map) return AddStaffSelectedCategoryChecked(value, Map<String, dynamic>.from(value));
    if (value is List && value.isNotEmpty) return AddStaffSelectedCategoryChecked.fromJsonValue(value.first);
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return AddStaffSelectedCategoryChecked.fromJsonValue(converted);
        }
      } catch (_) {}
      return AddStaffSelectedCategoryChecked(value, const <String, dynamic>{});
    }
    return AddStaffSelectedCategoryChecked.empty;
  }

  static List<AddStaffSelectedCategoryChecked> listFromJsonValue(Object? value) {
    if (value is List) return value.map(AddStaffSelectedCategoryChecked.fromJsonValue).toList();
    if (value is Map) return [AddStaffSelectedCategoryChecked.fromJsonValue(value)];
    if (value != null) return [AddStaffSelectedCategoryChecked.fromJsonValue(value)];
    return const <AddStaffSelectedCategoryChecked>[];
  }

  Object? toJson() => rawValue is Map ? data : (rawValue ?? data);

  @override
  String toString() => (rawValue ?? data).toString();

  /// Read by qlib's qIsUnset: true when nothing was ever assigned.
  bool qIsEmpty() => rawValue == null && data.isEmpty;

  AddStaffSelectedCategoryChecked copyWith() => this;

  dynamic operator [](Object? key) => data[key?.toString()];
}
