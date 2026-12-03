import 'package:json_annotation/json_annotation.dart';

part 'app_staff_list_data.g.dart';

@JsonSerializable(explicitToJson: true)
class AppStaffListData {
  final Object? display_name;
  final Object? is_active;
  final Object? categories;
  final Object? username;
  final Object? phone;
  final Object? id;
  final Object? category_id;
  final Object? name;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = AppStaffListData();

  const AppStaffListData({
    this.display_name = null,
    this.is_active = null,
    this.categories = null,
    this.username = null,
    this.phone = null,
    this.id = null,
    this.category_id = null,
    this.name = null,
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory AppStaffListData.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$AppStaffListDataFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static AppStaffListData fromJsonValue(Object? value) {
    if (value is AppStaffListData) return value;
    if (value is Map) {
      final nested = ['display_name', 'is_active', 'categories', 'username', 'phone', 'id', 'category_id', 'name'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return AppStaffListData.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return AppStaffListData.fromJson(value);
    }
    if (value is Map) {
      return AppStaffListData.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return AppStaffListData.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return AppStaffListData.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    return AppStaffListData.empty;
  }

  static List<AppStaffListData> listFromJsonValue(Object? value) {
    if (value is List<AppStaffListData>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(AppStaffListData.fromJsonValue).toList();
    }
    if (value is Map || value is AppStaffListData) {
      final single = AppStaffListData.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <AppStaffListData>[single];
      }
    }
    return const <AppStaffListData>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$AppStaffListDataToJson(this) : <String, dynamic>{..._extra, ..._$AppStaffListDataToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  AppStaffListData _withExtra(Map<String, dynamic> extra) {
    return AppStaffListData(
      display_name: display_name,
      is_active: is_active,
      categories: categories,
      username: username,
      phone: phone,
      id: id,
      category_id: category_id,
      name: name,
      extra: extra,
    );
  }

  AppStaffListData copyWith({
    Object? display_name,
    Object? is_active,
    Object? categories,
    Object? username,
    Object? phone,
    Object? id,
    Object? category_id,
    Object? name,
  }) {
    return AppStaffListData(
      display_name: display_name ?? this.display_name,
      is_active: is_active ?? this.is_active,
      categories: categories ?? this.categories,
      username: username ?? this.username,
      phone: phone ?? this.phone,
      id: id ?? this.id,
      category_id: category_id ?? this.category_id,
      name: name ?? this.name,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'display_name':
        return display_name;
      case 'is_active':
        return is_active;
      case 'categories':
        return categories;
      case 'username':
        return username;
      case 'phone':
        return phone;
      case 'id':
        return id;
      case 'category_id':
        return category_id;
      case 'name':
        return name;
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

