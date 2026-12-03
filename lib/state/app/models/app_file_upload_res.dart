import 'package:json_annotation/json_annotation.dart';

part 'app_file_upload_res.g.dart';

@JsonSerializable(explicitToJson: true)
class AppFileUploadResDataPayload {
  final Object? kind;
  final Object? name;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = AppFileUploadResDataPayload();

  const AppFileUploadResDataPayload({
    this.kind = null,
    this.name = null,
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory AppFileUploadResDataPayload.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$AppFileUploadResDataPayloadFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static AppFileUploadResDataPayload fromJsonValue(Object? value) {
    if (value is AppFileUploadResDataPayload) return value;
    if (value is Map) {
      final nested = ['kind', 'name'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return AppFileUploadResDataPayload.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return AppFileUploadResDataPayload.fromJson(value);
    }
    if (value is Map) {
      return AppFileUploadResDataPayload.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return AppFileUploadResDataPayload.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return AppFileUploadResDataPayload.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    return AppFileUploadResDataPayload.empty;
  }

  static List<AppFileUploadResDataPayload> listFromJsonValue(Object? value) {
    if (value is List<AppFileUploadResDataPayload>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(AppFileUploadResDataPayload.fromJsonValue).toList();
    }
    if (value is Map || value is AppFileUploadResDataPayload) {
      final single = AppFileUploadResDataPayload.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <AppFileUploadResDataPayload>[single];
      }
    }
    return const <AppFileUploadResDataPayload>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$AppFileUploadResDataPayloadToJson(this) : <String, dynamic>{..._extra, ..._$AppFileUploadResDataPayloadToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  AppFileUploadResDataPayload _withExtra(Map<String, dynamic> extra) {
    return AppFileUploadResDataPayload(
      kind: kind,
      name: name,
      extra: extra,
    );
  }

  AppFileUploadResDataPayload copyWith({
    Object? kind,
    Object? name,
  }) {
    return AppFileUploadResDataPayload(
      kind: kind ?? this.kind,
      name: name ?? this.name,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'kind':
        return kind;
      case 'name':
        return name;
      default:
        return null;
    }
  }
}

@JsonSerializable(explicitToJson: true)
class AppFileUploadResLink {
  final Object? url;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = AppFileUploadResLink();

  const AppFileUploadResLink({
    this.url = null,
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory AppFileUploadResLink.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$AppFileUploadResLinkFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static AppFileUploadResLink fromJsonValue(Object? value) {
    if (value is AppFileUploadResLink) return value;
    if (value is Map) {
      final nested = ['url'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return AppFileUploadResLink.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return AppFileUploadResLink.fromJson(value);
    }
    if (value is Map) {
      return AppFileUploadResLink.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return AppFileUploadResLink.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return AppFileUploadResLink.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    if (value != null) {
      return AppFileUploadResLink.fromJson({'url': value});
    }
    return AppFileUploadResLink.empty;
  }

  static List<AppFileUploadResLink> listFromJsonValue(Object? value) {
    if (value is List<AppFileUploadResLink>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(AppFileUploadResLink.fromJsonValue).toList();
    }
    if (value is Map || value is AppFileUploadResLink) {
      final single = AppFileUploadResLink.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <AppFileUploadResLink>[single];
      }
    }
    return const <AppFileUploadResLink>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$AppFileUploadResLinkToJson(this) : <String, dynamic>{..._extra, ..._$AppFileUploadResLinkToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  AppFileUploadResLink _withExtra(Map<String, dynamic> extra) {
    return AppFileUploadResLink(
      url: url,
      extra: extra,
    );
  }

  AppFileUploadResLink copyWith({
    Object? url,
  }) {
    return AppFileUploadResLink(
      url: url ?? this.url,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'url':
        return url;
      default:
        return null;
    }
  }
}

@JsonSerializable(explicitToJson: true)
class AppFileUploadRes {
  @JsonKey(name: 'data', fromJson: AppFileUploadResDataPayload.fromJsonValue)
  final AppFileUploadResDataPayload data;
  @JsonKey(name: 'link', fromJson: AppFileUploadResLink.fromJsonValue)
  final AppFileUploadResLink link;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = AppFileUploadRes();

  const AppFileUploadRes({
    this.data = AppFileUploadResDataPayload.empty,
    this.link = AppFileUploadResLink.empty,
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory AppFileUploadRes.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$AppFileUploadResFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static AppFileUploadRes fromJsonValue(Object? value) {
    if (value is AppFileUploadRes) return value;
    if (value is Map) {
      final nested = ['data', 'link'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return AppFileUploadRes.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return AppFileUploadRes.fromJson(value);
    }
    if (value is Map) {
      return AppFileUploadRes.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return AppFileUploadRes.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return AppFileUploadRes.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    return AppFileUploadRes.empty;
  }

  static List<AppFileUploadRes> listFromJsonValue(Object? value) {
    if (value is List<AppFileUploadRes>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(AppFileUploadRes.fromJsonValue).toList();
    }
    if (value is Map || value is AppFileUploadRes) {
      final single = AppFileUploadRes.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <AppFileUploadRes>[single];
      }
    }
    return const <AppFileUploadRes>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$AppFileUploadResToJson(this) : <String, dynamic>{..._extra, ..._$AppFileUploadResToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  AppFileUploadRes _withExtra(Map<String, dynamic> extra) {
    return AppFileUploadRes(
      data: data,
      link: link,
      extra: extra,
    );
  }

  AppFileUploadRes copyWith({
    AppFileUploadResDataPayload? data,
    AppFileUploadResLink? link,
  }) {
    return AppFileUploadRes(
      data: data ?? this.data,
      link: link ?? this.link,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'data':
        return data;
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

