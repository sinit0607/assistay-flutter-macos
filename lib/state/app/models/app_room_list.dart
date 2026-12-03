import 'package:json_annotation/json_annotation.dart';

part 'app_room_list.g.dart';

@JsonSerializable(explicitToJson: true)
class AppRoomList {
  final Object? is_active;
  final Object? name;
  final Object? floor;
  final Object? code;
  final Object? id;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = AppRoomList();

  const AppRoomList({
    this.is_active = null,
    this.name = null,
    this.floor = null,
    this.code = null,
    this.id = null,
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory AppRoomList.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$AppRoomListFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static AppRoomList fromJsonValue(Object? value) {
    if (value is AppRoomList) return value;
    if (value is Map) {
      final nested = ['is_active', 'name', 'floor', 'code', 'id'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return AppRoomList.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return AppRoomList.fromJson(value);
    }
    if (value is Map) {
      return AppRoomList.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return AppRoomList.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return AppRoomList.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    return AppRoomList.empty;
  }

  static List<AppRoomList> listFromJsonValue(Object? value) {
    if (value is List<AppRoomList>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(AppRoomList.fromJsonValue).toList();
    }
    if (value is Map || value is AppRoomList) {
      final single = AppRoomList.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <AppRoomList>[single];
      }
    }
    return const <AppRoomList>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$AppRoomListToJson(this) : <String, dynamic>{..._extra, ..._$AppRoomListToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  AppRoomList _withExtra(Map<String, dynamic> extra) {
    return AppRoomList(
      is_active: is_active,
      name: name,
      floor: floor,
      code: code,
      id: id,
      extra: extra,
    );
  }

  AppRoomList copyWith({
    Object? is_active,
    Object? name,
    Object? floor,
    Object? code,
    Object? id,
  }) {
    return AppRoomList(
      is_active: is_active ?? this.is_active,
      name: name ?? this.name,
      floor: floor ?? this.floor,
      code: code ?? this.code,
      id: id ?? this.id,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'is_active':
        return is_active;
      case 'name':
        return name;
      case 'floor':
        return floor;
      case 'code':
        return code;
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

