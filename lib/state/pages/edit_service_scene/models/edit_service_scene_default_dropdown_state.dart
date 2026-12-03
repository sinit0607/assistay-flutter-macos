import 'package:json_annotation/json_annotation.dart';

part 'edit_service_scene_default_dropdown_state.g.dart';

@JsonSerializable(explicitToJson: true)
class EditServiceSceneDefaultDropdownState {
  @JsonKey(name: 'key', fromJson: _anyToString)
  final String key;
  @JsonKey(name: 'value', fromJson: _anyToString)
  final String value;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = EditServiceSceneDefaultDropdownState();

  const EditServiceSceneDefaultDropdownState({
    this.key = '',
    this.value = '',
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory EditServiceSceneDefaultDropdownState.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$EditServiceSceneDefaultDropdownStateFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static EditServiceSceneDefaultDropdownState fromJsonValue(Object? value) {
    if (value is EditServiceSceneDefaultDropdownState) return value;
    if (value is Map) {
      final nested = ['key', 'value'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return EditServiceSceneDefaultDropdownState.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return EditServiceSceneDefaultDropdownState.fromJson(value);
    }
    if (value is Map) {
      return EditServiceSceneDefaultDropdownState.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return EditServiceSceneDefaultDropdownState.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return EditServiceSceneDefaultDropdownState.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    return EditServiceSceneDefaultDropdownState.empty;
  }

  static List<EditServiceSceneDefaultDropdownState> listFromJsonValue(Object? value) {
    if (value is List<EditServiceSceneDefaultDropdownState>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(EditServiceSceneDefaultDropdownState.fromJsonValue).toList();
    }
    if (value is Map || value is EditServiceSceneDefaultDropdownState) {
      final single = EditServiceSceneDefaultDropdownState.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <EditServiceSceneDefaultDropdownState>[single];
      }
    }
    return const <EditServiceSceneDefaultDropdownState>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$EditServiceSceneDefaultDropdownStateToJson(this) : <String, dynamic>{..._extra, ..._$EditServiceSceneDefaultDropdownStateToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  EditServiceSceneDefaultDropdownState _withExtra(Map<String, dynamic> extra) {
    return EditServiceSceneDefaultDropdownState(
      key: key,
      value: value,
      extra: extra,
    );
  }

  EditServiceSceneDefaultDropdownState copyWith({
    String? key,
    String? value,
  }) {
    return EditServiceSceneDefaultDropdownState(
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

