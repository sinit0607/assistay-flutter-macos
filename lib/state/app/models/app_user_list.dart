import 'package:json_annotation/json_annotation.dart';

part 'app_user_list.g.dart';

@JsonSerializable(explicitToJson: true)
class AppUserList {
  @JsonKey(name: 'id', fromJson: _anyToInt)
  final int id;
  @JsonKey(name: 'username', fromJson: _anyToString)
  final String username;
  @JsonKey(name: 'display_name', fromJson: _anyToString)
  final String display_name;
  @JsonKey(name: 'role', fromJson: _anyToString)
  final String role;
  @JsonKey(name: 'phone', fromJson: _anyToString)
  final String phone;
  @JsonKey(name: 'is_active', fromJson: _anyToInt)
  final int is_active;
  @JsonKey(name: 'last_login_at', fromJson: _anyToString)
  final String last_login_at;
  @JsonKey(name: 'created_at', fromJson: _anyToString)
  final String created_at;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = AppUserList();

  const AppUserList({
    this.id = 0,
    this.username = '',
    this.display_name = '',
    this.role = '',
    this.phone = '',
    this.is_active = 0,
    this.last_login_at = '',
    this.created_at = '',
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory AppUserList.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$AppUserListFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static AppUserList fromJsonValue(Object? value) {
    if (value is AppUserList) return value;
    if (value is Map) {
      final nested = ['id', 'username', 'display_name', 'role', 'phone', 'is_active', 'last_login_at', 'created_at'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return AppUserList.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return AppUserList.fromJson(value);
    }
    if (value is Map) {
      return AppUserList.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return AppUserList.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return AppUserList.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    return AppUserList.empty;
  }

  static List<AppUserList> listFromJsonValue(Object? value) {
    if (value is List<AppUserList>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(AppUserList.fromJsonValue).toList();
    }
    if (value is Map || value is AppUserList) {
      final single = AppUserList.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <AppUserList>[single];
      }
    }
    return const <AppUserList>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$AppUserListToJson(this) : <String, dynamic>{..._extra, ..._$AppUserListToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  AppUserList _withExtra(Map<String, dynamic> extra) {
    return AppUserList(
      id: id,
      username: username,
      display_name: display_name,
      role: role,
      phone: phone,
      is_active: is_active,
      last_login_at: last_login_at,
      created_at: created_at,
      extra: extra,
    );
  }

  AppUserList copyWith({
    int? id,
    String? username,
    String? display_name,
    String? role,
    String? phone,
    int? is_active,
    String? last_login_at,
    String? created_at,
  }) {
    return AppUserList(
      id: id ?? this.id,
      username: username ?? this.username,
      display_name: display_name ?? this.display_name,
      role: role ?? this.role,
      phone: phone ?? this.phone,
      is_active: is_active ?? this.is_active,
      last_login_at: last_login_at ?? this.last_login_at,
      created_at: created_at ?? this.created_at,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'id':
        return id;
      case 'username':
        return username;
      case 'display_name':
        return display_name;
      case 'role':
        return role;
      case 'phone':
        return phone;
      case 'is_active':
        return is_active;
      case 'last_login_at':
        return last_login_at;
      case 'created_at':
        return created_at;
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

