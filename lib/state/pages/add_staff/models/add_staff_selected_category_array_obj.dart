class AddStaffSelectedCategoryArrayObj {
  final Object? rawValue;
  final Map<String, dynamic> data;

  static const empty = AddStaffSelectedCategoryArrayObj();

  const AddStaffSelectedCategoryArrayObj([this.rawValue, this.data = const <String, dynamic>{}]);

  factory AddStaffSelectedCategoryArrayObj.fromValue(Object? value) {
    if (value is Map<String, dynamic>) {
      return AddStaffSelectedCategoryArrayObj(value, value);
    } else if (value is Map) {
      return AddStaffSelectedCategoryArrayObj(value, Map<String, dynamic>.from(value));
    } else {
      return AddStaffSelectedCategoryArrayObj(value, const <String, dynamic>{});
    }
  }

  factory AddStaffSelectedCategoryArrayObj.fromJson(Map<String, dynamic> json) => AddStaffSelectedCategoryArrayObj(json, json);

  static AddStaffSelectedCategoryArrayObj fromJsonValue(Object? value) {
    if (value is AddStaffSelectedCategoryArrayObj) return value;
    if (value is Map<String, dynamic>) return AddStaffSelectedCategoryArrayObj(value, value);
    if (value is Map) return AddStaffSelectedCategoryArrayObj(value, Map<String, dynamic>.from(value));
    if (value is List && value.isNotEmpty) return AddStaffSelectedCategoryArrayObj.fromJsonValue(value.first);
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return AddStaffSelectedCategoryArrayObj.fromJsonValue(converted);
        }
      } catch (_) {}
      return AddStaffSelectedCategoryArrayObj(value, const <String, dynamic>{});
    }
    return AddStaffSelectedCategoryArrayObj.empty;
  }

  static List<AddStaffSelectedCategoryArrayObj> listFromJsonValue(Object? value) {
    if (value is List) return value.map(AddStaffSelectedCategoryArrayObj.fromJsonValue).toList();
    if (value is Map) return [AddStaffSelectedCategoryArrayObj.fromJsonValue(value)];
    if (value != null) return [AddStaffSelectedCategoryArrayObj.fromJsonValue(value)];
    return const <AddStaffSelectedCategoryArrayObj>[];
  }

  Object? toJson() => rawValue is Map ? data : (rawValue ?? data);

  @override
  String toString() => (rawValue ?? data).toString();

  /// Read by qlib's qIsUnset: true when nothing was ever assigned.
  bool qIsEmpty() => rawValue == null && data.isEmpty;

  AddStaffSelectedCategoryArrayObj copyWith() => this;

  dynamic operator [](Object? key) => data[key?.toString()];
}
