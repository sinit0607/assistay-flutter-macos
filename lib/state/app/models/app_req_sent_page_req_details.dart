import 'package:json_annotation/json_annotation.dart';

part 'app_req_sent_page_req_details.g.dart';

@JsonSerializable(explicitToJson: true)
class AppReqSentPageReqDetails {
  final Object? category;
  final Object? room;
  final Object? id;
  final Object? note;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = AppReqSentPageReqDetails();

  const AppReqSentPageReqDetails({
    this.category = null,
    this.room = null,
    this.id = null,
    this.note = null,
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory AppReqSentPageReqDetails.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$AppReqSentPageReqDetailsFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static AppReqSentPageReqDetails fromJsonValue(Object? value) {
    if (value is AppReqSentPageReqDetails) return value;
    if (value is Map) {
      final nested = ['category', 'room', 'id', 'note'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return AppReqSentPageReqDetails.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return AppReqSentPageReqDetails.fromJson(value);
    }
    if (value is Map) {
      return AppReqSentPageReqDetails.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return AppReqSentPageReqDetails.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return AppReqSentPageReqDetails.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    return AppReqSentPageReqDetails.empty;
  }

  static List<AppReqSentPageReqDetails> listFromJsonValue(Object? value) {
    if (value is List<AppReqSentPageReqDetails>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(AppReqSentPageReqDetails.fromJsonValue).toList();
    }
    if (value is Map || value is AppReqSentPageReqDetails) {
      final single = AppReqSentPageReqDetails.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <AppReqSentPageReqDetails>[single];
      }
    }
    return const <AppReqSentPageReqDetails>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$AppReqSentPageReqDetailsToJson(this) : <String, dynamic>{..._extra, ..._$AppReqSentPageReqDetailsToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  AppReqSentPageReqDetails _withExtra(Map<String, dynamic> extra) {
    return AppReqSentPageReqDetails(
      category: category,
      room: room,
      id: id,
      note: note,
      extra: extra,
    );
  }

  AppReqSentPageReqDetails copyWith({
    Object? category,
    Object? room,
    Object? id,
    Object? note,
  }) {
    return AppReqSentPageReqDetails(
      category: category ?? this.category,
      room: room ?? this.room,
      id: id ?? this.id,
      note: note ?? this.note,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'category':
        return category;
      case 'room':
        return room;
      case 'id':
        return id;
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

