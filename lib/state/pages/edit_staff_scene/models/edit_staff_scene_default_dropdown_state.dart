import 'package:json_annotation/json_annotation.dart';

part 'edit_staff_scene_default_dropdown_state.g.dart';

@JsonSerializable(explicitToJson: true)
class EditStaffSceneDefaultDropdownState {
  @JsonKey(name: 'key', fromJson: _anyToString)
  final String key;
  @JsonKey(name: 'value', fromJson: _anyToString)
  final String value;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = EditStaffSceneDefaultDropdownState();

  const EditStaffSceneDefaultDropdownState({
    this.key = '',
    this.value = '',
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory EditStaffSceneDefaultDropdownState.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$EditStaffSceneDefaultDropdownStateFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static EditStaffSceneDefaultDropdownState fromJsonValue(Object? value) {
    if (value is EditStaffSceneDefaultDropdownState) return value;
    if (value is Map) {
      final nested = ['key', 'value'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return EditStaffSceneDefaultDropdownState.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return EditStaffSceneDefaultDropdownState.fromJson(value);
    }
    if (value is Map) {
      return EditStaffSceneDefaultDropdownState.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return EditStaffSceneDefaultDropdownState.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return EditStaffSceneDefaultDropdownState.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    return EditStaffSceneDefaultDropdownState.empty;
  }

  static List<EditStaffSceneDefaultDropdownState> listFromJsonValue(Object? value) {
    if (value is List<EditStaffSceneDefaultDropdownState>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(EditStaffSceneDefaultDropdownState.fromJsonValue).toList();
    }
    if (value is Map || value is EditStaffSceneDefaultDropdownState) {
      final single = EditStaffSceneDefaultDropdownState.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <EditStaffSceneDefaultDropdownState>[single];
      }
    }
    return const <EditStaffSceneDefaultDropdownState>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$EditStaffSceneDefaultDropdownStateToJson(this) : <String, dynamic>{..._extra, ..._$EditStaffSceneDefaultDropdownStateToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  EditStaffSceneDefaultDropdownState _withExtra(Map<String, dynamic> extra) {
    return EditStaffSceneDefaultDropdownState(
      key: key,
      value: value,
      extra: extra,
    );
  }

  EditStaffSceneDefaultDropdownState copyWith({
    String? key,
    String? value,
  }) {
    return EditStaffSceneDefaultDropdownState(
      key: key ?? this.key,
      value: value ?? this.value,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'key':
        return key;
      case 'value':
        return value;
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

