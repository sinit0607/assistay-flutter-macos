import 'package:json_annotation/json_annotation.dart';

part 'app_users_req_details_data.g.dart';

@JsonSerializable(explicitToJson: true)
class AppUsersReqDetailsData {
  final Object? created_at;
  final Object? category;
  final Object? accepted_by_name;
  final Object? status;
  final Object? note;
  final Object? room_id;
  final Object? room;
  final Object? requester;
  final Object? accepted_at;
  final Object? id;
  final Object? category_icon;
  final Object? label;
  final Object? accepted_by;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = AppUsersReqDetailsData();

  const AppUsersReqDetailsData({
    this.created_at = null,
    this.category = null,
    this.accepted_by_name = null,
    this.status = null,
    this.note = null,
    this.room_id = null,
    this.room = null,
    this.requester = null,
    this.accepted_at = null,
    this.id = null,
    this.category_icon = null,
    this.label = null,
    this.accepted_by = null,
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory AppUsersReqDetailsData.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$AppUsersReqDetailsDataFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static AppUsersReqDetailsData fromJsonValue(Object? value) {
    if (value is AppUsersReqDetailsData) return value;
    if (value is Map) {
      final nested = ['created_at', 'category', 'accepted_by_name', 'status', 'note', 'room_id', 'room', 'requester', 'accepted_at', 'id', 'category_icon', 'label', 'accepted_by'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return AppUsersReqDetailsData.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return AppUsersReqDetailsData.fromJson(value);
    }
    if (value is Map) {
      return AppUsersReqDetailsData.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return AppUsersReqDetailsData.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return AppUsersReqDetailsData.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    return AppUsersReqDetailsData.empty;
  }

  static List<AppUsersReqDetailsData> listFromJsonValue(Object? value) {
    if (value is List<AppUsersReqDetailsData>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(AppUsersReqDetailsData.fromJsonValue).toList();
    }
    if (value is Map || value is AppUsersReqDetailsData) {
      final single = AppUsersReqDetailsData.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <AppUsersReqDetailsData>[single];
      }
    }
    return const <AppUsersReqDetailsData>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$AppUsersReqDetailsDataToJson(this) : <String, dynamic>{..._extra, ..._$AppUsersReqDetailsDataToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  AppUsersReqDetailsData _withExtra(Map<String, dynamic> extra) {
    return AppUsersReqDetailsData(
      created_at: created_at,
      category: category,
      accepted_by_name: accepted_by_name,
      status: status,
      note: note,
      room_id: room_id,
      room: room,
      requester: requester,
      accepted_at: accepted_at,
      id: id,
      category_icon: category_icon,
      label: label,
      accepted_by: accepted_by,
      extra: extra,
    );
  }

  AppUsersReqDetailsData copyWith({
    Object? created_at,
    Object? category,
    Object? accepted_by_name,
    Object? status,
    Object? note,
    Object? room_id,
    Object? room,
    Object? requester,
    Object? accepted_at,
    Object? id,
    Object? category_icon,
    Object? label,
    Object? accepted_by,
  }) {
    return AppUsersReqDetailsData(
      created_at: created_at ?? this.created_at,
      category: category ?? this.category,
      accepted_by_name: accepted_by_name ?? this.accepted_by_name,
      status: status ?? this.status,
      note: note ?? this.note,
      room_id: room_id ?? this.room_id,
      room: room ?? this.room,
      requester: requester ?? this.requester,
      accepted_at: accepted_at ?? this.accepted_at,
      id: id ?? this.id,
      category_icon: category_icon ?? this.category_icon,
      label: label ?? this.label,
      accepted_by: accepted_by ?? this.accepted_by,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'created_at':
        return created_at;
      case 'category':
        return category;
      case 'accepted_by_name':
        return accepted_by_name;
      case 'status':
        return status;
      case 'note':
        return note;
      case 'room_id':
        return room_id;
      case 'room':
        return room;
      case 'requester':
        return requester;
      case 'accepted_at':
        return accepted_at;
      case 'id':
        return id;
      case 'category_icon':
        return category_icon;
      case 'label':
        return label;
      case 'accepted_by':
        return accepted_by;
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

