import 'package:json_annotation/json_annotation.dart';

part 'app_selected_user_for_edit.g.dart';

@JsonSerializable(explicitToJson: true)
class AppSelectedUserForEdit {
  final Object? username;
  final Object? display_name;
  final Object? role;
  final Object? is_active;
  final Object? id;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = AppSelectedUserForEdit();

  const AppSelectedUserForEdit({
    this.username = null,
    this.display_name = null,
    this.role = null,
    this.is_active = null,
    this.id = null,
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory AppSelectedUserForEdit.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$AppSelectedUserForEditFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static AppSelectedUserForEdit fromJsonValue(Object? value) {
    if (value is AppSelectedUserForEdit) return value;
    if (value is Map) {
      final nested = ['username', 'display_name', 'role', 'is_active', 'id'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return AppSelectedUserForEdit.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return AppSelectedUserForEdit.fromJson(value);
    }
    if (value is Map) {
      return AppSelectedUserForEdit.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return AppSelectedUserForEdit.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return AppSelectedUserForEdit.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    return AppSelectedUserForEdit.empty;
  }

  static List<AppSelectedUserForEdit> listFromJsonValue(Object? value) {
    if (value is List<AppSelectedUserForEdit>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(AppSelectedUserForEdit.fromJsonValue).toList();
    }
    if (value is Map || value is AppSelectedUserForEdit) {
      final single = AppSelectedUserForEdit.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <AppSelectedUserForEdit>[single];
      }
    }
    return const <AppSelectedUserForEdit>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$AppSelectedUserForEditToJson(this) : <String, dynamic>{..._extra, ..._$AppSelectedUserForEditToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  AppSelectedUserForEdit _withExtra(Map<String, dynamic> extra) {
    return AppSelectedUserForEdit(
      username: username,
      display_name: display_name,
      role: role,
      is_active: is_active,
      id: id,
      extra: extra,
    );
  }

  AppSelectedUserForEdit copyWith({
    Object? username,
    Object? display_name,
    Object? role,
    Object? is_active,
    Object? id,
  }) {
    return AppSelectedUserForEdit(
      username: username ?? this.username,
      display_name: display_name ?? this.display_name,
      role: role ?? this.role,
      is_active: is_active ?? this.is_active,
      id: id ?? this.id,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'username':
        return username;
      case 'display_name':
        return display_name;
      case 'role':
        return role;
      case 'is_active':
        return is_active;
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

