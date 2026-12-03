import 'package:json_annotation/json_annotation.dart';

part 'app_selected_req_data_object.g.dart';

@JsonSerializable(explicitToJson: true)
class AppSelectedReqDataObject {
  final Object? created_at;
  final Object? label;
  final Object? category;
  final Object? requester;
  final Object? status;
  final Object? category_icon;
  final Object? id;
  final Object? accepted_at;
  final Object? note;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = AppSelectedReqDataObject();

  const AppSelectedReqDataObject({
    this.created_at = null,
    this.label = null,
    this.category = null,
    this.requester = null,
    this.status = null,
    this.category_icon = null,
    this.id = null,
    this.accepted_at = null,
    this.note = null,
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory AppSelectedReqDataObject.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$AppSelectedReqDataObjectFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static AppSelectedReqDataObject fromJsonValue(Object? value) {
    if (value is AppSelectedReqDataObject) return value;
    if (value is Map) {
      final nested = ['created_at', 'label', 'category', 'requester', 'status', 'category_icon', 'id', 'accepted_at', 'note'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return AppSelectedReqDataObject.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return AppSelectedReqDataObject.fromJson(value);
    }
    if (value is Map) {
      return AppSelectedReqDataObject.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return AppSelectedReqDataObject.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return AppSelectedReqDataObject.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    return AppSelectedReqDataObject.empty;
  }

  static List<AppSelectedReqDataObject> listFromJsonValue(Object? value) {
    if (value is List<AppSelectedReqDataObject>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(AppSelectedReqDataObject.fromJsonValue).toList();
    }
    if (value is Map || value is AppSelectedReqDataObject) {
      final single = AppSelectedReqDataObject.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <AppSelectedReqDataObject>[single];
      }
    }
    return const <AppSelectedReqDataObject>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$AppSelectedReqDataObjectToJson(this) : <String, dynamic>{..._extra, ..._$AppSelectedReqDataObjectToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  AppSelectedReqDataObject _withExtra(Map<String, dynamic> extra) {
    return AppSelectedReqDataObject(
      created_at: created_at,
      label: label,
      category: category,
      requester: requester,
      status: status,
      category_icon: category_icon,
      id: id,
      accepted_at: accepted_at,
      note: note,
      extra: extra,
    );
  }

  AppSelectedReqDataObject copyWith({
    Object? created_at,
    Object? label,
    Object? category,
    Object? requester,
    Object? status,
    Object? category_icon,
    Object? id,
    Object? accepted_at,
    Object? note,
  }) {
    return AppSelectedReqDataObject(
      created_at: created_at ?? this.created_at,
      label: label ?? this.label,
      category: category ?? this.category,
      requester: requester ?? this.requester,
      status: status ?? this.status,
      category_icon: category_icon ?? this.category_icon,
      id: id ?? this.id,
      accepted_at: accepted_at ?? this.accepted_at,
      note: note ?? this.note,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'created_at':
        return created_at;
      case 'label':
        return label;
      case 'category':
        return category;
      case 'requester':
        return requester;
      case 'status':
        return status;
      case 'category_icon':
        return category_icon;
      case 'id':
        return id;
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

