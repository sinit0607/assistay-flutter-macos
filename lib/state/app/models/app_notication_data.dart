import 'package:json_annotation/json_annotation.dart';

part 'app_notication_data.g.dart';

@JsonSerializable(explicitToJson: true)
class AppNoticationData {
  @JsonKey(name: 'id', fromJson: _anyToInt)
  final int id;
  @JsonKey(name: 'request_id', fromJson: _anyToInt)
  final int request_id;
  @JsonKey(name: 'kind', fromJson: _anyToString)
  final String kind;
  @JsonKey(name: 'title', fromJson: _anyToString)
  final String title;
  @JsonKey(name: 'body', fromJson: _anyToString)
  final String body;
  final Object? read_at;
  @JsonKey(name: 'created_at', fromJson: _anyToString)
  final String created_at;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = AppNoticationData();

  const AppNoticationData({
    this.id = 0,
    this.request_id = 0,
    this.kind = '',
    this.title = '',
    this.body = '',
    this.read_at = null,
    this.created_at = '',
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory AppNoticationData.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$AppNoticationDataFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static AppNoticationData fromJsonValue(Object? value) {
    if (value is AppNoticationData) return value;
    if (value is Map) {
      final nested = ['id', 'request_id', 'kind', 'title', 'body', 'read_at', 'created_at'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return AppNoticationData.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return AppNoticationData.fromJson(value);
    }
    if (value is Map) {
      return AppNoticationData.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return AppNoticationData.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return AppNoticationData.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    return AppNoticationData.empty;
  }

  static List<AppNoticationData> listFromJsonValue(Object? value) {
    if (value is List<AppNoticationData>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(AppNoticationData.fromJsonValue).toList();
    }
    if (value is Map || value is AppNoticationData) {
      final single = AppNoticationData.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <AppNoticationData>[single];
      }
    }
    return const <AppNoticationData>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$AppNoticationDataToJson(this) : <String, dynamic>{..._extra, ..._$AppNoticationDataToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  AppNoticationData _withExtra(Map<String, dynamic> extra) {
    return AppNoticationData(
      id: id,
      request_id: request_id,
      kind: kind,
      title: title,
      body: body,
      read_at: read_at,
      created_at: created_at,
      extra: extra,
    );
  }

  AppNoticationData copyWith({
    int? id,
    int? request_id,
    String? kind,
    String? title,
    String? body,
    Object? read_at,
    String? created_at,
  }) {
    return AppNoticationData(
      id: id ?? this.id,
      request_id: request_id ?? this.request_id,
      kind: kind ?? this.kind,
      title: title ?? this.title,
      body: body ?? this.body,
      read_at: read_at ?? this.read_at,
      created_at: created_at ?? this.created_at,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'id':
        return id;
      case 'request_id':
        return request_id;
      case 'kind':
        return kind;
      case 'title':
        return title;
      case 'body':
        return body;
      case 'read_at':
        return read_at;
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

