import 'package:json_annotation/json_annotation.dart';

part 'edit_staff_tmp_cat_obj.g.dart';

@JsonSerializable(explicitToJson: true)
class EditStaffTmpCatObj {
  final Object? category_id;
  final Object? name;
  final Object? id;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = EditStaffTmpCatObj();

  const EditStaffTmpCatObj({
    this.category_id = null,
    this.name = null,
    this.id = null,
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory EditStaffTmpCatObj.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$EditStaffTmpCatObjFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static EditStaffTmpCatObj fromJsonValue(Object? value) {
    if (value is EditStaffTmpCatObj) return value;
    if (value is Map) {
      final nested = ['category_id', 'name', 'id'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return EditStaffTmpCatObj.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return EditStaffTmpCatObj.fromJson(value);
    }
    if (value is Map) {
      return EditStaffTmpCatObj.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return EditStaffTmpCatObj.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return EditStaffTmpCatObj.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    return EditStaffTmpCatObj.empty;
  }

  static List<EditStaffTmpCatObj> listFromJsonValue(Object? value) {
    if (value is List<EditStaffTmpCatObj>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(EditStaffTmpCatObj.fromJsonValue).toList();
    }
    if (value is Map || value is EditStaffTmpCatObj) {
      final single = EditStaffTmpCatObj.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <EditStaffTmpCatObj>[single];
      }
    }
    return const <EditStaffTmpCatObj>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$EditStaffTmpCatObjToJson(this) : <String, dynamic>{..._extra, ..._$EditStaffTmpCatObjToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  EditStaffTmpCatObj _withExtra(Map<String, dynamic> extra) {
    return EditStaffTmpCatObj(
      category_id: category_id,
      name: name,
      id: id,
      extra: extra,
    );
  }

  EditStaffTmpCatObj copyWith({
    Object? category_id,
    Object? name,
    Object? id,
  }) {
    return EditStaffTmpCatObj(
      category_id: category_id ?? this.category_id,
      name: name ?? this.name,
      id: id ?? this.id,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'category_id':
        return category_id;
      case 'name':
        return name;
      case 'id':
        return id;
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

