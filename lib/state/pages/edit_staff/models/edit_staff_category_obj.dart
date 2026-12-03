import 'package:json_annotation/json_annotation.dart';

part 'edit_staff_category_obj.g.dart';

@JsonSerializable(explicitToJson: true)
class EditStaffCategoryObj {
  final Object? id;
  final Object? name;
  final Object? is_checked;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = EditStaffCategoryObj();

  const EditStaffCategoryObj({
    this.id = null,
    this.name = null,
    this.is_checked = null,
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory EditStaffCategoryObj.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$EditStaffCategoryObjFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static EditStaffCategoryObj fromJsonValue(Object? value) {
    if (value is EditStaffCategoryObj) return value;
    if (value is Map) {
      final nested = ['id', 'name', 'is_checked'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return EditStaffCategoryObj.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return EditStaffCategoryObj.fromJson(value);
    }
    if (value is Map) {
      return EditStaffCategoryObj.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return EditStaffCategoryObj.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return EditStaffCategoryObj.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    return EditStaffCategoryObj.empty;
  }

  static List<EditStaffCategoryObj> listFromJsonValue(Object? value) {
    if (value is List<EditStaffCategoryObj>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(EditStaffCategoryObj.fromJsonValue).toList();
    }
    if (value is Map || value is EditStaffCategoryObj) {
      final single = EditStaffCategoryObj.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <EditStaffCategoryObj>[single];
      }
    }
    return const <EditStaffCategoryObj>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$EditStaffCategoryObjToJson(this) : <String, dynamic>{..._extra, ..._$EditStaffCategoryObjToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  EditStaffCategoryObj _withExtra(Map<String, dynamic> extra) {
    return EditStaffCategoryObj(
      id: id,
      name: name,
      is_checked: is_checked,
      extra: extra,
    );
  }

  EditStaffCategoryObj copyWith({
    Object? id,
    Object? name,
    Object? is_checked,
  }) {
    return EditStaffCategoryObj(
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

