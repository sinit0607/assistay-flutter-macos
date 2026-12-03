import 'package:json_annotation/json_annotation.dart';

part 'user_list_users_role_tab.g.dart';

@JsonSerializable(explicitToJson: true)
class UserListUsersRoleTabCurrentIndex {
  final Object? is_selected;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = UserListUsersRoleTabCurrentIndex();

  const UserListUsersRoleTabCurrentIndex({
    this.is_selected = null,
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory UserListUsersRoleTabCurrentIndex.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$UserListUsersRoleTabCurrentIndexFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static UserListUsersRoleTabCurrentIndex fromJsonValue(Object? value) {
    if (value is UserListUsersRoleTabCurrentIndex) return value;
    if (value is Map) {
      final nested = ['is_selected'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return UserListUsersRoleTabCurrentIndex.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return UserListUsersRoleTabCurrentIndex.fromJson(value);
    }
    if (value is Map) {
      return UserListUsersRoleTabCurrentIndex.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return UserListUsersRoleTabCurrentIndex.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return UserListUsersRoleTabCurrentIndex.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    if (value != null) {
      return UserListUsersRoleTabCurrentIndex.fromJson({'is_selected': value});
    }
    return UserListUsersRoleTabCurrentIndex.empty;
  }

  static List<UserListUsersRoleTabCurrentIndex> listFromJsonValue(Object? value) {
    if (value is List<UserListUsersRoleTabCurrentIndex>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(UserListUsersRoleTabCurrentIndex.fromJsonValue).toList();
    }
    if (value is Map || value is UserListUsersRoleTabCurrentIndex) {
      final single = UserListUsersRoleTabCurrentIndex.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <UserListUsersRoleTabCurrentIndex>[single];
      }
    }
    return const <UserListUsersRoleTabCurrentIndex>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$UserListUsersRoleTabCurrentIndexToJson(this) : <String, dynamic>{..._extra, ..._$UserListUsersRoleTabCurrentIndexToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  UserListUsersRoleTabCurrentIndex _withExtra(Map<String, dynamic> extra) {
    return UserListUsersRoleTabCurrentIndex(
      is_selected: is_selected,
      extra: extra,
    );
  }

  UserListUsersRoleTabCurrentIndex copyWith({
    Object? is_selected,
  }) {
    return UserListUsersRoleTabCurrentIndex(
      is_selected: is_selected ?? this.is_selected,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'is_selected':
        return is_selected;
      default:
        return null;
    }
  }
}

@JsonSerializable(explicitToJson: true)
class UserListUsersRoleTab {
  @JsonKey(name: 'name', fromJson: _anyToString)
  final String name;
  @JsonKey(name: 'value', fromJson: _anyToString)
  final String value;
  @JsonKey(name: 'is_selected', fromJson: _anyToBool)
  final bool is_selected;
  @JsonKey(name: 'Current Index', fromJson: UserListUsersRoleTabCurrentIndex.fromJsonValue)
  final UserListUsersRoleTabCurrentIndex Current_Index;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = UserListUsersRoleTab();

  const UserListUsersRoleTab({
    this.name = '',
    this.value = '',
    this.is_selected = false,
    this.Current_Index = UserListUsersRoleTabCurrentIndex.empty,
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory UserListUsersRoleTab.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$UserListUsersRoleTabFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static UserListUsersRoleTab fromJsonValue(Object? value) {
    if (value is UserListUsersRoleTab) return value;
    if (value is Map) {
      final nested = ['name', 'value', 'is_selected', 'Current Index'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return UserListUsersRoleTab.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return UserListUsersRoleTab.fromJson(value);
    }
    if (value is Map) {
      return UserListUsersRoleTab.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return UserListUsersRoleTab.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return UserListUsersRoleTab.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    return UserListUsersRoleTab.empty;
  }

  static List<UserListUsersRoleTab> listFromJsonValue(Object? value) {
    if (value is List<UserListUsersRoleTab>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(UserListUsersRoleTab.fromJsonValue).toList();
    }
    if (value is Map || value is UserListUsersRoleTab) {
      final single = UserListUsersRoleTab.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <UserListUsersRoleTab>[single];
      }
    }
    return const <UserListUsersRoleTab>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$UserListUsersRoleTabToJson(this) : <String, dynamic>{..._extra, ..._$UserListUsersRoleTabToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  UserListUsersRoleTab _withExtra(Map<String, dynamic> extra) {
    return UserListUsersRoleTab(
      name: name,
      value: value,
      is_selected: is_selected,
      Current_Index: Current_Index,
      extra: extra,
    );
  }

  UserListUsersRoleTab copyWith({
    String? name,
    String? value,
    bool? is_selected,
    UserListUsersRoleTabCurrentIndex? Current_Index,
  }) {
    return UserListUsersRoleTab(
      name: name ?? this.name,
      value: value ?? this.value,
      is_selected: is_selected ?? this.is_selected,
      Current_Index: Current_Index ?? this.Current_Index,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'name':
        return name;
      case 'value':
        return value;
      case 'is_selected':
        return is_selected;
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

