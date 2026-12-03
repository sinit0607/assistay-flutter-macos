import 'package:json_annotation/json_annotation.dart';

part 'app_req_count_sammary.g.dart';

@JsonSerializable(explicitToJson: true)
class AppReqCountSammary {
  @JsonKey(name: 'all', fromJson: _anyToInt)
  final int all;
  @JsonKey(name: 'pending', fromJson: _anyToInt)
  final int pending;
  @JsonKey(name: 'accepted', fromJson: _anyToInt)
  final int accepted;
  @JsonKey(name: 'completed', fromJson: _anyToInt)
  final int completed;
  @JsonKey(name: 'cancelled', fromJson: _anyToInt)
  final int cancelled;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = AppReqCountSammary();

  const AppReqCountSammary({
    this.all = 0,
    this.pending = 0,
    this.accepted = 0,
    this.completed = 0,
    this.cancelled = 0,
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory AppReqCountSammary.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$AppReqCountSammaryFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static AppReqCountSammary fromJsonValue(Object? value) {
    if (value is AppReqCountSammary) return value;
    if (value is Map) {
      final nested = ['all', 'pending', 'accepted', 'completed', 'cancelled'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return AppReqCountSammary.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return AppReqCountSammary.fromJson(value);
    }
    if (value is Map) {
      return AppReqCountSammary.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return AppReqCountSammary.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return AppReqCountSammary.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    return AppReqCountSammary.empty;
  }

  static List<AppReqCountSammary> listFromJsonValue(Object? value) {
    if (value is List<AppReqCountSammary>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(AppReqCountSammary.fromJsonValue).toList();
    }
    if (value is Map || value is AppReqCountSammary) {
      final single = AppReqCountSammary.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <AppReqCountSammary>[single];
      }
    }
    return const <AppReqCountSammary>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$AppReqCountSammaryToJson(this) : <String, dynamic>{..._extra, ..._$AppReqCountSammaryToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  AppReqCountSammary _withExtra(Map<String, dynamic> extra) {
    return AppReqCountSammary(
      all: all,
      pending: pending,
      accepted: accepted,
      completed: completed,
      cancelled: cancelled,
      extra: extra,
    );
  }

  AppReqCountSammary copyWith({
    int? all,
    int? pending,
    int? accepted,
    int? completed,
    int? cancelled,
  }) {
    return AppReqCountSammary(
      all: all ?? this.all,
      pending: pending ?? this.pending,
      accepted: accepted ?? this.accepted,
      completed: completed ?? this.completed,
      cancelled: cancelled ?? this.cancelled,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'all':
        return all;
      case 'pending':
        return pending;
      case 'accepted':
        return accepted;
      case 'completed':
        return completed;
      case 'cancelled':
        return cancelled;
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

