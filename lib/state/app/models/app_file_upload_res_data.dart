import 'package:json_annotation/json_annotation.dart';

part 'app_file_upload_res_data.g.dart';

@JsonSerializable(explicitToJson: true)
class AppFileUploadResData {
  final Object? name;
  final Object? kind;
  final Object? url;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = AppFileUploadResData();

  const AppFileUploadResData({
    this.name = null,
    this.kind = null,
    this.url = null,
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory AppFileUploadResData.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$AppFileUploadResDataFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static AppFileUploadResData fromJsonValue(Object? value) {
    if (value is AppFileUploadResData) return value;
    if (value is Map) {
      final nested = ['name', 'kind', 'url'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return AppFileUploadResData.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return AppFileUploadResData.fromJson(value);
    }
    if (value is Map) {
      return AppFileUploadResData.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return AppFileUploadResData.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return AppFileUploadResData.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    return AppFileUploadResData.empty;
  }

  static List<AppFileUploadResData> listFromJsonValue(Object? value) {
    if (value is List<AppFileUploadResData>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(AppFileUploadResData.fromJsonValue).toList();
    }
    if (value is Map || value is AppFileUploadResData) {
      final single = AppFileUploadResData.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <AppFileUploadResData>[single];
      }
    }
    return const <AppFileUploadResData>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$AppFileUploadResDataToJson(this) : <String, dynamic>{..._extra, ..._$AppFileUploadResDataToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  AppFileUploadResData _withExtra(Map<String, dynamic> extra) {
    return AppFileUploadResData(
      name: name,
      kind: kind,
      url: url,
      extra: extra,
    );
  }

  AppFileUploadResData copyWith({
    Object? name,
    Object? kind,
    Object? url,
  }) {
    return AppFileUploadResData(
      name: name ?? this.name,
      kind: kind ?? this.kind,
      url: url ?? this.url,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'name':
        return name;
      case 'kind':
        return kind;
      case 'url':
        return url;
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

