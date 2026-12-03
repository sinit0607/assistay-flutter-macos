import 'package:json_annotation/json_annotation.dart';

part 'add_staff_category_obj.g.dart';

@JsonSerializable(explicitToJson: true)
class AddStaffCategoryObj {
  final Object? id;
  final Object? name;
  final Object? is_checked;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = AddStaffCategoryObj();

  const AddStaffCategoryObj({
    this.id = null,
    this.name = null,
    this.is_checked = null,
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory AddStaffCategoryObj.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$AddStaffCategoryObjFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static AddStaffCategoryObj fromJsonValue(Object? value) {
    if (value is AddStaffCategoryObj) return value;
    if (value is Map) {
      final nested = ['id', 'name', 'is_checked'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return AddStaffCategoryObj.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return AddStaffCategoryObj.fromJson(value);
    }
    if (value is Map) {
      return AddStaffCategoryObj.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return AddStaffCategoryObj.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return AddStaffCategoryObj.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    return AddStaffCategoryObj.empty;
  }

  static List<AddStaffCategoryObj> listFromJsonValue(Object? value) {
    if (value is List<AddStaffCategoryObj>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(AddStaffCategoryObj.fromJsonValue).toList();
    }
    if (value is Map || value is AddStaffCategoryObj) {
      final single = AddStaffCategoryObj.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <AddStaffCategoryObj>[single];
      }
    }
    return const <AddStaffCategoryObj>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$AddStaffCategoryObjToJson(this) : <String, dynamic>{..._extra, ..._$AddStaffCategoryObjToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  AddStaffCategoryObj _withExtra(Map<String, dynamic> extra) {
    return AddStaffCategoryObj(
      id: id,
      name: name,
      is_checked: is_checked,
      extra: extra,
    );
  }

  AddStaffCategoryObj copyWith({
    Object? id,
    Object? name,
    Object? is_checked,
  }) {
    return AddStaffCategoryObj(
      id: id ?? this.id,
      name: name ?? this.name,
      is_checked: is_checked ?? this.is_checked,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'id':
        return id;
      case 'name':
        return name;
      case 'is_checked':
        return is_checked;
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

