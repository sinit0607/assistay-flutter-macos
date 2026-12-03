import 'package:json_annotation/json_annotation.dart';

part 'app_attachedment_data_object.g.dart';

@JsonSerializable(explicitToJson: true)
class AppAttachedmentDataObject {
  @JsonKey(name: 'kind', fromJson: _anyToString)
  final String kind;
  @JsonKey(name: 'name', fromJson: _anyToString)
  final String name;
  @JsonKey(name: 'url', fromJson: _anyToString)
  final String url;
  final Object? link;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = AppAttachedmentDataObject();

  const AppAttachedmentDataObject({
    this.kind = '',
    this.name = '',
    this.url = '',
    this.link = null,
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory AppAttachedmentDataObject.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$AppAttachedmentDataObjectFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static AppAttachedmentDataObject fromJsonValue(Object? value) {
    if (value is AppAttachedmentDataObject) return value;
    if (value is Map) {
      final nested = ['kind', 'name', 'url', 'link'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return AppAttachedmentDataObject.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return AppAttachedmentDataObject.fromJson(value);
    }
    if (value is Map) {
      return AppAttachedmentDataObject.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return AppAttachedmentDataObject.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return AppAttachedmentDataObject.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    return AppAttachedmentDataObject.empty;
  }

  static List<AppAttachedmentDataObject> listFromJsonValue(Object? value) {
    if (value is List<AppAttachedmentDataObject>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(AppAttachedmentDataObject.fromJsonValue).toList();
    }
    if (value is Map || value is AppAttachedmentDataObject) {
      final single = AppAttachedmentDataObject.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <AppAttachedmentDataObject>[single];
      }
    }
    return const <AppAttachedmentDataObject>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$AppAttachedmentDataObjectToJson(this) : <String, dynamic>{..._extra, ..._$AppAttachedmentDataObjectToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  AppAttachedmentDataObject _withExtra(Map<String, dynamic> extra) {
    return AppAttachedmentDataObject(
      kind: kind,
      name: name,
      url: url,
      link: link,
      extra: extra,
    );
  }

  AppAttachedmentDataObject copyWith({
    String? kind,
    String? name,
    String? url,
    Object? link,
  }) {
    return AppAttachedmentDataObject(
      kind: kind ?? this.kind,
      name: name ?? this.name,
      url: url ?? this.url,
      link: link ?? this.link,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'kind':
        return kind;
      case 'name':
        return name;
      case 'url':
        return url;
      case 'link':
        return link;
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

