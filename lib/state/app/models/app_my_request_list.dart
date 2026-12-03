import 'package:json_annotation/json_annotation.dart';

part 'app_my_request_list.g.dart';

@JsonSerializable(explicitToJson: true)
class AppMyRequestList {
  final Object? status;
  final Object? id;
  final Object? created_at;
  final Object? category_icon;
  final Object? category;
  final Object? room;
  final Object? label;
  final Object? requester;
  final Object? accepted_at;
  final Object? note;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = AppMyRequestList();

  const AppMyRequestList({
    this.status = null,
    this.id = null,
    this.created_at = null,
    this.category_icon = null,
    this.category = null,
    this.room = null,
    this.label = null,
    this.requester = null,
    this.accepted_at = null,
    this.note = null,
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory AppMyRequestList.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$AppMyRequestListFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static AppMyRequestList fromJsonValue(Object? value) {
    if (value is AppMyRequestList) return value;
    if (value is Map) {
      final nested = ['status', 'id', 'created_at', 'category_icon', 'category', 'room', 'label', 'requester', 'accepted_at', 'note'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return AppMyRequestList.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return AppMyRequestList.fromJson(value);
    }
    if (value is Map) {
      return AppMyRequestList.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return AppMyRequestList.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return AppMyRequestList.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    return AppMyRequestList.empty;
  }

  static List<AppMyRequestList> listFromJsonValue(Object? value) {
    if (value is List<AppMyRequestList>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(AppMyRequestList.fromJsonValue).toList();
    }
    if (value is Map || value is AppMyRequestList) {
      final single = AppMyRequestList.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <AppMyRequestList>[single];
      }
    }
    return const <AppMyRequestList>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$AppMyRequestListToJson(this) : <String, dynamic>{..._extra, ..._$AppMyRequestListToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  AppMyRequestList _withExtra(Map<String, dynamic> extra) {
    return AppMyRequestList(
      status: status,
      id: id,
      created_at: created_at,
      category_icon: category_icon,
      category: category,
      room: room,
      label: label,
      requester: requester,
      accepted_at: accepted_at,
      note: note,
      extra: extra,
    );
  }

  AppMyRequestList copyWith({
    Object? status,
    Object? id,
    Object? created_at,
    Object? category_icon,
    Object? category,
    Object? room,
    Object? label,
    Object? requester,
    Object? accepted_at,
    Object? note,
  }) {
    return AppMyRequestList(
      status: status ?? this.status,
      id: id ?? this.id,
      created_at: created_at ?? this.created_at,
      category_icon: category_icon ?? this.category_icon,
      category: category ?? this.category,
      room: room ?? this.room,
      label: label ?? this.label,
      requester: requester ?? this.requester,
      accepted_at: accepted_at ?? this.accepted_at,
      note: note ?? this.note,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'status':
        return status;
      case 'id':
        return id;
      case 'created_at':
        return created_at;
      case 'category_icon':
        return category_icon;
      case 'category':
        return category;
      case 'room':
        return room;
      case 'label':
        return label;
      case 'requester':
        return requester;
      case 'accepted_at':
        return accepted_at;
      case 'note':
        return note;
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

