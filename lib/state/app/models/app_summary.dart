import 'package:json_annotation/json_annotation.dart';

part 'app_summary.g.dart';

@JsonSerializable(explicitToJson: true)
class AppSummary {
  @JsonKey(name: 'new', fromJson: _anyToInt)
  final int newValue;
  @JsonKey(name: 'accepted', fromJson: _anyToInt)
  final int accepted;
  @JsonKey(name: 'done_today', fromJson: _anyToInt)
  final int done_today;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = AppSummary();

  const AppSummary({
    this.newValue = 0,
    this.accepted = 0,
    this.done_today = 0,
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory AppSummary.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$AppSummaryFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static AppSummary fromJsonValue(Object? value) {
    if (value is AppSummary) return value;
    if (value is Map) {
      final nested = ['new', 'accepted', 'done_today'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return AppSummary.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return AppSummary.fromJson(value);
    }
    if (value is Map) {
      return AppSummary.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return AppSummary.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return AppSummary.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    return AppSummary.empty;
  }

  static List<AppSummary> listFromJsonValue(Object? value) {
    if (value is List<AppSummary>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(AppSummary.fromJsonValue).toList();
    }
    if (value is Map || value is AppSummary) {
      final single = AppSummary.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <AppSummary>[single];
      }
    }
    return const <AppSummary>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$AppSummaryToJson(this) : <String, dynamic>{..._extra, ..._$AppSummaryToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  AppSummary _withExtra(Map<String, dynamic> extra) {
    return AppSummary(
      newValue: newValue,
      accepted: accepted,
      done_today: done_today,
      extra: extra,
    );
  }

  AppSummary copyWith({
    int? newValue,
    int? accepted,
    int? done_today,
  }) {
    return AppSummary(
      newValue: newValue ?? this.newValue,
      accepted: accepted ?? this.accepted,
      done_today: done_today ?? this.done_today,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'new':
      case 'newValue':
        return newValue;
      case 'accepted':
        return accepted;
      case 'done_today':
        return done_today;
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

