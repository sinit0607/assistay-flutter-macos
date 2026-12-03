import 'package:json_annotation/json_annotation.dart';

part 'add_staff_new_category_list_array_object.g.dart';

@JsonSerializable(explicitToJson: true)
class AddStaffNewCategoryListArrayObjectCurrentIndex {
  final Object? is_checked;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = AddStaffNewCategoryListArrayObjectCurrentIndex();

  const AddStaffNewCategoryListArrayObjectCurrentIndex({
    this.is_checked = null,
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory AddStaffNewCategoryListArrayObjectCurrentIndex.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$AddStaffNewCategoryListArrayObjectCurrentIndexFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static AddStaffNewCategoryListArrayObjectCurrentIndex fromJsonValue(Object? value) {
    if (value is AddStaffNewCategoryListArrayObjectCurrentIndex) return value;
    if (value is Map) {
      final nested = ['is_checked'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return AddStaffNewCategoryListArrayObjectCurrentIndex.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return AddStaffNewCategoryListArrayObjectCurrentIndex.fromJson(value);
    }
    if (value is Map) {
      return AddStaffNewCategoryListArrayObjectCurrentIndex.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return AddStaffNewCategoryListArrayObjectCurrentIndex.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return AddStaffNewCategoryListArrayObjectCurrentIndex.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    if (value != null) {
      return AddStaffNewCategoryListArrayObjectCurrentIndex.fromJson({'is_checked': value});
    }
    return AddStaffNewCategoryListArrayObjectCurrentIndex.empty;
  }

  static List<AddStaffNewCategoryListArrayObjectCurrentIndex> listFromJsonValue(Object? value) {
    if (value is List<AddStaffNewCategoryListArrayObjectCurrentIndex>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(AddStaffNewCategoryListArrayObjectCurrentIndex.fromJsonValue).toList();
    }
    if (value is Map || value is AddStaffNewCategoryListArrayObjectCurrentIndex) {
      final single = AddStaffNewCategoryListArrayObjectCurrentIndex.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <AddStaffNewCategoryListArrayObjectCurrentIndex>[single];
      }
    }
    return const <AddStaffNewCategoryListArrayObjectCurrentIndex>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$AddStaffNewCategoryListArrayObjectCurrentIndexToJson(this) : <String, dynamic>{..._extra, ..._$AddStaffNewCategoryListArrayObjectCurrentIndexToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  AddStaffNewCategoryListArrayObjectCurrentIndex _withExtra(Map<String, dynamic> extra) {
    return AddStaffNewCategoryListArrayObjectCurrentIndex(
      is_checked: is_checked,
      extra: extra,
    );
  }

  AddStaffNewCategoryListArrayObjectCurrentIndex copyWith({
    Object? is_checked,
  }) {
    return AddStaffNewCategoryListArrayObjectCurrentIndex(
      is_checked: is_checked ?? this.is_checked,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'is_checked':
        return is_checked;
      default:
        return null;
    }
  }
}

@JsonSerializable(explicitToJson: true)
class AddStaffNewCategoryListArrayObject {
  final Object? is_checked;
  final Object? name;
  final Object? id;
  @JsonKey(name: 'Current Index', fromJson: AddStaffNewCategoryListArrayObjectCurrentIndex.fromJsonValue)
  final AddStaffNewCategoryListArrayObjectCurrentIndex Current_Index;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = AddStaffNewCategoryListArrayObject();

  const AddStaffNewCategoryListArrayObject({
    this.is_checked = null,
    this.name = null,
    this.id = null,
    this.Current_Index = AddStaffNewCategoryListArrayObjectCurrentIndex.empty,
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory AddStaffNewCategoryListArrayObject.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$AddStaffNewCategoryListArrayObjectFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static AddStaffNewCategoryListArrayObject fromJsonValue(Object? value) {
    if (value is AddStaffNewCategoryListArrayObject) return value;
    if (value is Map) {
      final nested = ['is_checked', 'name', 'id', 'Current Index'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return AddStaffNewCategoryListArrayObject.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return AddStaffNewCategoryListArrayObject.fromJson(value);
    }
    if (value is Map) {
      return AddStaffNewCategoryListArrayObject.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return AddStaffNewCategoryListArrayObject.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return AddStaffNewCategoryListArrayObject.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    return AddStaffNewCategoryListArrayObject.empty;
  }

  static List<AddStaffNewCategoryListArrayObject> listFromJsonValue(Object? value) {
    if (value is List<AddStaffNewCategoryListArrayObject>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(AddStaffNewCategoryListArrayObject.fromJsonValue).toList();
    }
    if (value is Map || value is AddStaffNewCategoryListArrayObject) {
      final single = AddStaffNewCategoryListArrayObject.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <AddStaffNewCategoryListArrayObject>[single];
      }
    }
    return const <AddStaffNewCategoryListArrayObject>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$AddStaffNewCategoryListArrayObjectToJson(this) : <String, dynamic>{..._extra, ..._$AddStaffNewCategoryListArrayObjectToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  AddStaffNewCategoryListArrayObject _withExtra(Map<String, dynamic> extra) {
    return AddStaffNewCategoryListArrayObject(
      is_checked: is_checked,
      name: name,
      id: id,
      Current_Index: Current_Index,
      extra: extra,
    );
  }

  AddStaffNewCategoryListArrayObject copyWith({
    Object? is_checked,
    Object? name,
    Object? id,
    AddStaffNewCategoryListArrayObjectCurrentIndex? Current_Index,
  }) {
    return AddStaffNewCategoryListArrayObject(
      is_checked: is_checked ?? this.is_checked,
      name: name ?? this.name,
      id: id ?? this.id,
      Current_Index: Current_Index ?? this.Current_Index,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'is_checked':
        return is_checked;
      case 'name':
        return name;
      case 'id':
        return id;
      case 'Current Index':
      case 'Current_Index':
        return Current_Index;
      default:
        return null;
    }
  }
}

List<Object?>? _jsonListSource(Object? value) {
  if (value is List) return value.cast<Object?>();
  if (value is Map) {
    final nested = value['data'] ?? value['items'] ?? value['records'] ?? value['results'] ?? value['list'] ?? value['users'];
    if (nested is List) return nested.cast<Object?>();
  }
  return null;
}

String _anyToString(Object? value) {
  if (value == null) return '';
  return value.toString();
}

List<String> _anyToStringList(Object? value) {
  if (value is List) {
    return value
        .map(_anyToString)
        .where((item) => item.trim().isNotEmpty)
        .toList();
  }
  final single = _anyToString(value);
  return single.trim().isEmpty ? const <String>[] : <String>[single];
}

int _anyToInt(Object? value) {
  if (value == null) return 0;
  if (value is int) return value;
  if (value is double) return value.toInt();
  if (value is String) return int.tryParse(value) ?? 0;
  return 0;
}

double _anyToDouble(Object? value) {
  if (value == null) return 0.0;
  if (value is double) return value;
  if (value is int) return value.toDouble();
  if (value is String) return double.tryParse(value) ?? 0.0;
  return 0.0;
}

bool _anyToBool(Object? value) {
  if (value == null) return false;
  if (value is bool) return value;
  if (value is int) return value != 0;
  if (value is String) {
    final lower = value.toLowerCase().trim();
    if (lower == 'true' || lower == '1') return true;
    if (lower == 'false' || lower == '0') return false;
  }
  return false;
}

