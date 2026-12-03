import 'package:json_annotation/json_annotation.dart';

part 'app_staff_completed_list.g.dart';

@JsonSerializable(explicitToJson: true)
class AppStaffCompletedList {
  @JsonKey(name: 'id', fromJson: _anyToInt)
  final int id;
  @JsonKey(name: 'status', fromJson: _anyToString)
  final String status;
  final Object? note;
  @JsonKey(name: 'room_id', fromJson: _anyToInt)
  final int room_id;
  @JsonKey(name: 'room', fromJson: _anyToString)
  final String room;
  @JsonKey(name: 'category_id', fromJson: _anyToInt)
  final int category_id;
  @JsonKey(name: 'category', fromJson: _anyToString)
  final String category;
  @JsonKey(name: 'category_icon', fromJson: _anyToString)
  final String category_icon;
  @JsonKey(name: 'label', fromJson: _anyToString)
  final String label;
  @JsonKey(name: 'accepted_by', fromJson: _anyToInt)
  final int accepted_by;
  @JsonKey(name: 'accepted_by_name', fromJson: _anyToString)
  final String accepted_by_name;
  @JsonKey(name: 'created_at', fromJson: _anyToString)
  final String created_at;
  @JsonKey(name: 'accepted_at', fromJson: _anyToString)
  final String accepted_at;
  final Object? completed_at;
  final Object? cancelled_at;
  @JsonKey(name: 'requester_id', fromJson: _anyToInt)
  final int requester_id;
  @JsonKey(name: 'requester', fromJson: _anyToString)
  final String requester;
  @JsonKey(name: 'requester_phone', fromJson: _anyToString)
  final String requester_phone;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = AppStaffCompletedList();

  const AppStaffCompletedList({
    this.id = 0,
    this.status = '',
    this.note = null,
    this.room_id = 0,
    this.room = '',
    this.category_id = 0,
    this.category = '',
    this.category_icon = '',
    this.label = '',
    this.accepted_by = 0,
    this.accepted_by_name = '',
    this.created_at = '',
    this.accepted_at = '',
    this.completed_at = null,
    this.cancelled_at = null,
    this.requester_id = 0,
    this.requester = '',
    this.requester_phone = '',
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory AppStaffCompletedList.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$AppStaffCompletedListFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static AppStaffCompletedList fromJsonValue(Object? value) {
    if (value is AppStaffCompletedList) return value;
    if (value is Map) {
      final nested = ['id', 'status', 'note', 'room_id', 'room', 'category_id', 'category', 'category_icon', 'label', 'accepted_by', 'accepted_by_name', 'created_at', 'accepted_at', 'completed_at', 'cancelled_at', 'requester_id', 'requester', 'requester_phone'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return AppStaffCompletedList.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return AppStaffCompletedList.fromJson(value);
    }
    if (value is Map) {
      return AppStaffCompletedList.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return AppStaffCompletedList.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return AppStaffCompletedList.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    return AppStaffCompletedList.empty;
  }

  static List<AppStaffCompletedList> listFromJsonValue(Object? value) {
    if (value is List<AppStaffCompletedList>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(AppStaffCompletedList.fromJsonValue).toList();
    }
    if (value is Map || value is AppStaffCompletedList) {
      final single = AppStaffCompletedList.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <AppStaffCompletedList>[single];
      }
    }
    return const <AppStaffCompletedList>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$AppStaffCompletedListToJson(this) : <String, dynamic>{..._extra, ..._$AppStaffCompletedListToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  AppStaffCompletedList _withExtra(Map<String, dynamic> extra) {
    return AppStaffCompletedList(
      id: id,
      status: status,
      note: note,
      room_id: room_id,
      room: room,
      category_id: category_id,
      category: category,
      category_icon: category_icon,
      label: label,
      accepted_by: accepted_by,
      accepted_by_name: accepted_by_name,
      created_at: created_at,
      accepted_at: accepted_at,
      completed_at: completed_at,
      cancelled_at: cancelled_at,
      requester_id: requester_id,
      requester: requester,
      requester_phone: requester_phone,
      extra: extra,
    );
  }

  AppStaffCompletedList copyWith({
    int? id,
    String? status,
    Object? note,
    int? room_id,
    String? room,
    int? category_id,
    String? category,
    String? category_icon,
    String? label,
    int? accepted_by,
    String? accepted_by_name,
    String? created_at,
    String? accepted_at,
    Object? completed_at,
    Object? cancelled_at,
    int? requester_id,
    String? requester,
    String? requester_phone,
  }) {
    return AppStaffCompletedList(
      id: id ?? this.id,
      status: status ?? this.status,
      note: note ?? this.note,
      room_id: room_id ?? this.room_id,
      room: room ?? this.room,
      category_id: category_id ?? this.category_id,
      category: category ?? this.category,
      category_icon: category_icon ?? this.category_icon,
      label: label ?? this.label,
      accepted_by: accepted_by ?? this.accepted_by,
      accepted_by_name: accepted_by_name ?? this.accepted_by_name,
      created_at: created_at ?? this.created_at,
      accepted_at: accepted_at ?? this.accepted_at,
      completed_at: completed_at ?? this.completed_at,
      cancelled_at: cancelled_at ?? this.cancelled_at,
      requester_id: requester_id ?? this.requester_id,
      requester: requester ?? this.requester,
      requester_phone: requester_phone ?? this.requester_phone,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'id':
        return id;
      case 'status':
        return status;
      case 'note':
        return note;
      case 'room_id':
        return room_id;
      case 'room':
        return room;
      case 'category_id':
        return category_id;
      case 'category':
        return category;
      case 'category_icon':
        return category_icon;
      case 'label':
        return label;
      case 'accepted_by':
        return accepted_by;
      case 'accepted_by_name':
        return accepted_by_name;
      case 'created_at':
        return created_at;
      case 'accepted_at':
        return accepted_at;
      case 'completed_at':
        return completed_at;
      case 'cancelled_at':
        return cancelled_at;
      case 'requester_id':
        return requester_id;
      case 'requester':
        return requester;
      case 'requester_phone':
        return requester_phone;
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

