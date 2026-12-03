import 'package:json_annotation/json_annotation.dart';

part 'app_toast.g.dart';

@JsonSerializable(explicitToJson: true)
class AppToast {
  @JsonKey(name: 'msg', fromJson: _anyToString)
  final String msg;
  @JsonKey(name: 'status', fromJson: _anyToString)
  final String status;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = AppToast();

  const AppToast({
    this.msg = '',
    this.status = '',
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory AppToast.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$AppToastFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static AppToast fromJsonValue(Object? value) {
    if (value is AppToast) return value;
    if (value is Map) {
      final nested = ['msg', 'status'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return AppToast.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return AppToast.fromJson(value);
    }
    if (value is Map) {
      return AppToast.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return AppToast.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return AppToast.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    return AppToast.empty;
  }

  static List<AppToast> listFromJsonValue(Object? value) {
    if (value is List<AppToast>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(AppToast.fromJsonValue).toList();
    }
    if (value is Map || value is AppToast) {
      final single = AppToast.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <AppToast>[single];
      }
    }
    return const <AppToast>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$AppToastToJson(this) : <String, dynamic>{..._extra, ..._$AppToastToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  AppToast _withExtra(Map<String, dynamic> extra) {
    return AppToast(
      msg: msg,
      status: status,
      extra: extra,
    );
  }

  AppToast copyWith({
    String? msg,
    String? status,
  }) {
    return AppToast(
      msg: msg ?? this.msg,
      status: status ?? this.status,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'msg':
        return msg;
      case 'status':
        return status;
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

