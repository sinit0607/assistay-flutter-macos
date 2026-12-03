import 'package:json_annotation/json_annotation.dart';

part 'app_login_data.g.dart';

@JsonSerializable(explicitToJson: true)
class AppLoginDataUser {
  final Object? role;
  final Object? name;
  final Object? uid;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = AppLoginDataUser();

  const AppLoginDataUser({
    this.role = null,
    this.name = null,
    this.uid = null,
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory AppLoginDataUser.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$AppLoginDataUserFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static AppLoginDataUser fromJsonValue(Object? value) {
    if (value is AppLoginDataUser) return value;
    if (value is Map) {
      final nested = ['role', 'name', 'uid'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return AppLoginDataUser.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return AppLoginDataUser.fromJson(value);
    }
    if (value is Map) {
      return AppLoginDataUser.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return AppLoginDataUser.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return AppLoginDataUser.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    return AppLoginDataUser.empty;
  }

  static List<AppLoginDataUser> listFromJsonValue(Object? value) {
    if (value is List<AppLoginDataUser>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(AppLoginDataUser.fromJsonValue).toList();
    }
    if (value is Map || value is AppLoginDataUser) {
      final single = AppLoginDataUser.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <AppLoginDataUser>[single];
      }
    }
    return const <AppLoginDataUser>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$AppLoginDataUserToJson(this) : <String, dynamic>{..._extra, ..._$AppLoginDataUserToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  AppLoginDataUser _withExtra(Map<String, dynamic> extra) {
    return AppLoginDataUser(
      role: role,
      name: name,
      uid: uid,
      extra: extra,
    );
  }

  AppLoginDataUser copyWith({
    Object? role,
    Object? name,
    Object? uid,
  }) {
    return AppLoginDataUser(
      role: role ?? this.role,
      name: name ?? this.name,
      uid: uid ?? this.uid,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'role':
        return role;
      case 'name':
        return name;
      case 'uid':
        return uid;
      default:
        return null;
    }
  }
}

@JsonSerializable(explicitToJson: true)
class AppLoginData {
  @JsonKey(name: 'user', fromJson: AppLoginDataUser.fromJsonValue)
  final AppLoginDataUser user;
  final Object? token;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = AppLoginData();

  const AppLoginData({
    this.user = AppLoginDataUser.empty,
    this.token = null,
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory AppLoginData.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$AppLoginDataFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static AppLoginData fromJsonValue(Object? value) {
    if (value is AppLoginData) return value;
    if (value is Map) {
      final nested = ['user', 'token'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return AppLoginData.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return AppLoginData.fromJson(value);
    }
    if (value is Map) {
      return AppLoginData.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return AppLoginData.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return AppLoginData.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    return AppLoginData.empty;
  }

  static List<AppLoginData> listFromJsonValue(Object? value) {
    if (value is List<AppLoginData>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(AppLoginData.fromJsonValue).toList();
    }
    if (value is Map || value is AppLoginData) {
      final single = AppLoginData.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <AppLoginData>[single];
      }
    }
    return const <AppLoginData>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$AppLoginDataToJson(this) : <String, dynamic>{..._extra, ..._$AppLoginDataToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  AppLoginData _withExtra(Map<String, dynamic> extra) {
    return AppLoginData(
      user: user,
      token: token,
      extra: extra,
    );
  }

  AppLoginData copyWith({
    AppLoginDataUser? user,
    Object? token,
  }) {
    return AppLoginData(
      user: user ?? this.user,
      token: token ?? this.token,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'user':
        return user;
      case 'token':
        return token;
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

