import 'package:json_annotation/json_annotation.dart';

part 'app_req_details_attachments_metadatas.g.dart';

@JsonSerializable(explicitToJson: true)
class AppReqDetailsAttachmentsMetadatas {
  final Object? created_at;
  final Object? name;
  final Object? kind;
  final Object? uploaded_by;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = AppReqDetailsAttachmentsMetadatas();

  const AppReqDetailsAttachmentsMetadatas({
    this.created_at = null,
    this.name = null,
    this.kind = null,
    this.uploaded_by = null,
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory AppReqDetailsAttachmentsMetadatas.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$AppReqDetailsAttachmentsMetadatasFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static AppReqDetailsAttachmentsMetadatas fromJsonValue(Object? value) {
    if (value is AppReqDetailsAttachmentsMetadatas) return value;
    if (value is Map) {
      final nested = ['created_at', 'name', 'kind', 'uploaded_by'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return AppReqDetailsAttachmentsMetadatas.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return AppReqDetailsAttachmentsMetadatas.fromJson(value);
    }
    if (value is Map) {
      return AppReqDetailsAttachmentsMetadatas.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return AppReqDetailsAttachmentsMetadatas.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return AppReqDetailsAttachmentsMetadatas.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    return AppReqDetailsAttachmentsMetadatas.empty;
  }

  static List<AppReqDetailsAttachmentsMetadatas> listFromJsonValue(Object? value) {
    if (value is List<AppReqDetailsAttachmentsMetadatas>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(AppReqDetailsAttachmentsMetadatas.fromJsonValue).toList();
    }
    if (value is Map || value is AppReqDetailsAttachmentsMetadatas) {
      final single = AppReqDetailsAttachmentsMetadatas.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <AppReqDetailsAttachmentsMetadatas>[single];
      }
    }
    return const <AppReqDetailsAttachmentsMetadatas>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$AppReqDetailsAttachmentsMetadatasToJson(this) : <String, dynamic>{..._extra, ..._$AppReqDetailsAttachmentsMetadatasToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  AppReqDetailsAttachmentsMetadatas _withExtra(Map<String, dynamic> extra) {
    return AppReqDetailsAttachmentsMetadatas(
      created_at: created_at,
      name: name,
      kind: kind,
      uploaded_by: uploaded_by,
      extra: extra,
    );
  }

  AppReqDetailsAttachmentsMetadatas copyWith({
    Object? created_at,
    Object? name,
    Object? kind,
    Object? uploaded_by,
  }) {
    return AppReqDetailsAttachmentsMetadatas(
      created_at: created_at ?? this.created_at,
      name: name ?? this.name,
      kind: kind ?? this.kind,
      uploaded_by: uploaded_by ?? this.uploaded_by,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'created_at':
        return created_at;
      case 'name':
        return name;
      case 'kind':
        return kind;
      case 'uploaded_by':
        return uploaded_by;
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

