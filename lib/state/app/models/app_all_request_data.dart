import 'package:json_annotation/json_annotation.dart';

part 'app_all_request_data.g.dart';

@JsonSerializable(explicitToJson: true)
class AppAllRequestData {
  final Object? id;
  final Object? created_at;
  final Object? status;
  final Object? category_icon;
  final Object? label;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = AppAllRequestData();

  const AppAllRequestData({
    this.id = null,
    this.created_at = null,
    this.status = null,
    this.category_icon = null,
    this.label = null,
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory AppAllRequestData.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$AppAllRequestDataFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static AppAllRequestData fromJsonValue(Object? value) {
    if (value is AppAllRequestData) return value;
    if (value is Map) {
      final nested = ['id', 'created_at', 'status', 'category_icon', 'label'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return AppAllRequestData.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return AppAllRequestData.fromJson(value);
    }
    if (value is Map) {
      return AppAllRequestData.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return AppAllRequestData.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return AppAllRequestData.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    return AppAllRequestData.empty;
  }

  static List<AppAllRequestData> listFromJsonValue(Object? value) {
    if (value is List<AppAllRequestData>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(AppAllRequestData.fromJsonValue).toList();
    }
    if (value is Map || value is AppAllRequestData) {
      final single = AppAllRequestData.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <AppAllRequestData>[single];
      }
    }
    return const <AppAllRequestData>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$AppAllRequestDataToJson(this) : <String, dynamic>{..._extra, ..._$AppAllRequestDataToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  AppAllRequestData _withExtra(Map<String, dynamic> extra) {
    return AppAllRequestData(
      id: id,
      created_at: created_at,
      status: status,
      category_icon: category_icon,
      label: label,
      extra: extra,
    );
  }

  AppAllRequestData copyWith({
    Object? id,
    Object? created_at,
    Object? status,
    Object? category_icon,
    Object? label,
  }) {
    return AppAllRequestData(
      id: id ?? this.id,
      created_at: created_at ?? this.created_at,
      status: status ?? this.status,
      category_icon: category_icon ?? this.category_icon,
      label: label ?? this.label,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'id':
        return id;
      case 'created_at':
        return created_at;
      case 'status':
        return status;
      case 'category_icon':
        return category_icon;
      case 'label':
        return label;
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

