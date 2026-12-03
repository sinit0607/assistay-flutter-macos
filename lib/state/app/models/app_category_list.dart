import 'package:json_annotation/json_annotation.dart';

part 'app_category_list.g.dart';

@JsonSerializable(explicitToJson: true)
class AppCategoryList {
  final Object? name;
  final Object? icon;
  final Object? id;
  final Object? is_active;
  final Object? updated_at;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = AppCategoryList();

  const AppCategoryList({
    this.name = null,
    this.icon = null,
    this.id = null,
    this.is_active = null,
    this.updated_at = null,
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory AppCategoryList.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$AppCategoryListFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static AppCategoryList fromJsonValue(Object? value) {
    if (value is AppCategoryList) return value;
    if (value is Map) {
      final nested = ['name', 'icon', 'id', 'is_active', 'updated_at'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return AppCategoryList.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return AppCategoryList.fromJson(value);
    }
    if (value is Map) {
      return AppCategoryList.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return AppCategoryList.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return AppCategoryList.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    return AppCategoryList.empty;
  }

  static List<AppCategoryList> listFromJsonValue(Object? value) {
    if (value is List<AppCategoryList>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(AppCategoryList.fromJsonValue).toList();
    }
    if (value is Map || value is AppCategoryList) {
      final single = AppCategoryList.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <AppCategoryList>[single];
      }
    }
    return const <AppCategoryList>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$AppCategoryListToJson(this) : <String, dynamic>{..._extra, ..._$AppCategoryListToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  AppCategoryList _withExtra(Map<String, dynamic> extra) {
    return AppCategoryList(
      name: name,
      icon: icon,
      id: id,
      is_active: is_active,
      updated_at: updated_at,
      extra: extra,
    );
  }

  AppCategoryList copyWith({
    Object? name,
    Object? icon,
    Object? id,
    Object? is_active,
    Object? updated_at,
  }) {
    return AppCategoryList(
      name: name ?? this.name,
      icon: icon ?? this.icon,
      id: id ?? this.id,
      is_active: is_active ?? this.is_active,
      updated_at: updated_at ?? this.updated_at,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'name':
        return name;
      case 'icon':
        return icon;
      case 'id':
        return id;
      case 'is_active':
        return is_active;
      case 'updated_at':
        return updated_at;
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

