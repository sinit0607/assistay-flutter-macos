import 'package:json_annotation/json_annotation.dart';

part 'add_staff_scene_default_dropdown_state.g.dart';

@JsonSerializable(explicitToJson: true)
class AddStaffSceneDefaultDropdownState {
  @JsonKey(name: 'value', fromJson: _anyToString)
  final String value;
  @JsonKey(name: 'key', fromJson: _anyToString)
  final String key;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = AddStaffSceneDefaultDropdownState();

  const AddStaffSceneDefaultDropdownState({
    this.value = '',
    this.key = '',
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory AddStaffSceneDefaultDropdownState.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$AddStaffSceneDefaultDropdownStateFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static AddStaffSceneDefaultDropdownState fromJsonValue(Object? value) {
    if (value is AddStaffSceneDefaultDropdownState) return value;
    if (value is Map) {
      final nested = ['value', 'key'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return AddStaffSceneDefaultDropdownState.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return AddStaffSceneDefaultDropdownState.fromJson(value);
    }
    if (value is Map) {
      return AddStaffSceneDefaultDropdownState.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return AddStaffSceneDefaultDropdownState.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return AddStaffSceneDefaultDropdownState.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    return AddStaffSceneDefaultDropdownState.empty;
  }

  static List<AddStaffSceneDefaultDropdownState> listFromJsonValue(Object? value) {
    if (value is List<AddStaffSceneDefaultDropdownState>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(AddStaffSceneDefaultDropdownState.fromJsonValue).toList();
    }
    if (value is Map || value is AddStaffSceneDefaultDropdownState) {
      final single = AddStaffSceneDefaultDropdownState.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <AddStaffSceneDefaultDropdownState>[single];
      }
    }
    return const <AddStaffSceneDefaultDropdownState>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$AddStaffSceneDefaultDropdownStateToJson(this) : <String, dynamic>{..._extra, ..._$AddStaffSceneDefaultDropdownStateToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  AddStaffSceneDefaultDropdownState _withExtra(Map<String, dynamic> extra) {
    return AddStaffSceneDefaultDropdownState(
      value: value,
      key: key,
      extra: extra,
    );
  }

  AddStaffSceneDefaultDropdownState copyWith({
    String? value,
    String? key,
  }) {
    return AddStaffSceneDefaultDropdownState(
      value: value ?? this.value,
      key: key ?? this.key,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'value':
        return value;
      case 'key':
        return key;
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

