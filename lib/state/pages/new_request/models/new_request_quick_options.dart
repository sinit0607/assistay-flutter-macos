import 'package:json_annotation/json_annotation.dart';

part 'new_request_quick_options.g.dart';

@JsonSerializable(explicitToJson: true)
class NewRequestQuickOptionsCurrentIndex {
  final Object? is_selected;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = NewRequestQuickOptionsCurrentIndex();

  const NewRequestQuickOptionsCurrentIndex({
    this.is_selected = null,
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory NewRequestQuickOptionsCurrentIndex.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$NewRequestQuickOptionsCurrentIndexFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static NewRequestQuickOptionsCurrentIndex fromJsonValue(Object? value) {
    if (value is NewRequestQuickOptionsCurrentIndex) return value;
    if (value is Map) {
      final nested = ['is_selected'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return NewRequestQuickOptionsCurrentIndex.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return NewRequestQuickOptionsCurrentIndex.fromJson(value);
    }
    if (value is Map) {
      return NewRequestQuickOptionsCurrentIndex.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return NewRequestQuickOptionsCurrentIndex.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return NewRequestQuickOptionsCurrentIndex.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    if (value != null) {
      return NewRequestQuickOptionsCurrentIndex.fromJson({'is_selected': value});
    }
    return NewRequestQuickOptionsCurrentIndex.empty;
  }

  static List<NewRequestQuickOptionsCurrentIndex> listFromJsonValue(Object? value) {
    if (value is List<NewRequestQuickOptionsCurrentIndex>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(NewRequestQuickOptionsCurrentIndex.fromJsonValue).toList();
    }
    if (value is Map || value is NewRequestQuickOptionsCurrentIndex) {
      final single = NewRequestQuickOptionsCurrentIndex.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <NewRequestQuickOptionsCurrentIndex>[single];
      }
    }
    return const <NewRequestQuickOptionsCurrentIndex>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$NewRequestQuickOptionsCurrentIndexToJson(this) : <String, dynamic>{..._extra, ..._$NewRequestQuickOptionsCurrentIndexToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  NewRequestQuickOptionsCurrentIndex _withExtra(Map<String, dynamic> extra) {
    return NewRequestQuickOptionsCurrentIndex(
      is_selected: is_selected,
      extra: extra,
    );
  }

  NewRequestQuickOptionsCurrentIndex copyWith({
    Object? is_selected,
  }) {
    return NewRequestQuickOptionsCurrentIndex(
      is_selected: is_selected ?? this.is_selected,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'is_selected':
        return is_selected;
      default:
        return null;
    }
  }
}

@JsonSerializable(explicitToJson: true)
class NewRequestQuickOptions {
  @JsonKey(name: 'name', fromJson: _anyToString)
  final String name;
  @JsonKey(name: 'is_selected', fromJson: _anyToString)
  final String is_selected;
  @JsonKey(name: 'Current Index', fromJson: NewRequestQuickOptionsCurrentIndex.fromJsonValue)
  final NewRequestQuickOptionsCurrentIndex Current_Index;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = NewRequestQuickOptions();

  const NewRequestQuickOptions({
    this.name = '',
    this.is_selected = '',
    this.Current_Index = NewRequestQuickOptionsCurrentIndex.empty,
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory NewRequestQuickOptions.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$NewRequestQuickOptionsFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static NewRequestQuickOptions fromJsonValue(Object? value) {
    if (value is NewRequestQuickOptions) return value;
    if (value is Map) {
      final nested = ['name', 'is_selected', 'Current Index'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return NewRequestQuickOptions.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return NewRequestQuickOptions.fromJson(value);
    }
    if (value is Map) {
      return NewRequestQuickOptions.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return NewRequestQuickOptions.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return NewRequestQuickOptions.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    return NewRequestQuickOptions.empty;
  }

  static List<NewRequestQuickOptions> listFromJsonValue(Object? value) {
    if (value is List<NewRequestQuickOptions>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(NewRequestQuickOptions.fromJsonValue).toList();
    }
    if (value is Map || value is NewRequestQuickOptions) {
      final single = NewRequestQuickOptions.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <NewRequestQuickOptions>[single];
      }
    }
    return const <NewRequestQuickOptions>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$NewRequestQuickOptionsToJson(this) : <String, dynamic>{..._extra, ..._$NewRequestQuickOptionsToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  NewRequestQuickOptions _withExtra(Map<String, dynamic> extra) {
    return NewRequestQuickOptions(
      name: name,
      is_selected: is_selected,
      Current_Index: Current_Index,
      extra: extra,
    );
  }

  NewRequestQuickOptions copyWith({
    String? name,
    String? is_selected,
    NewRequestQuickOptionsCurrentIndex? Current_Index,
  }) {
    return NewRequestQuickOptions(
      name: name ?? this.name,
      is_selected: is_selected ?? this.is_selected,
      Current_Index: Current_Index ?? this.Current_Index,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'name':
        return name;
      case 'is_selected':
        return is_selected;
      case 'Current Index':
      case 'Current_Index':
        return Current_Index;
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

