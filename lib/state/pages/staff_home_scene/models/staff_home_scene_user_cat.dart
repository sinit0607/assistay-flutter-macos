import 'package:json_annotation/json_annotation.dart';

part 'staff_home_scene_user_cat.g.dart';

@JsonSerializable(explicitToJson: true)
class StaffHomeSceneUserCat {
  @JsonKey(name: 'category_id', fromJson: _anyToInt)
  final int category_id;
  @JsonKey(name: 'name', fromJson: _anyToString)
  final String name;
  @JsonKey(name: 'icon', fromJson: _anyToString)
  final String icon;
  @JsonKey(name: 'color', fromJson: _anyToString)
  final String color;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = StaffHomeSceneUserCat();

  const StaffHomeSceneUserCat({
    this.category_id = 0,
    this.name = '',
    this.icon = '',
    this.color = '',
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory StaffHomeSceneUserCat.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$StaffHomeSceneUserCatFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static StaffHomeSceneUserCat fromJsonValue(Object? value) {
    if (value is StaffHomeSceneUserCat) return value;
    if (value is Map) {
      final nested = ['category_id', 'name', 'icon', 'color'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return StaffHomeSceneUserCat.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return StaffHomeSceneUserCat.fromJson(value);
    }
    if (value is Map) {
      return StaffHomeSceneUserCat.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return StaffHomeSceneUserCat.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return StaffHomeSceneUserCat.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    return StaffHomeSceneUserCat.empty;
  }

  static List<StaffHomeSceneUserCat> listFromJsonValue(Object? value) {
    if (value is List<StaffHomeSceneUserCat>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(StaffHomeSceneUserCat.fromJsonValue).toList();
    }
    if (value is Map || value is StaffHomeSceneUserCat) {
      final single = StaffHomeSceneUserCat.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <StaffHomeSceneUserCat>[single];
      }
    }
    return const <StaffHomeSceneUserCat>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$StaffHomeSceneUserCatToJson(this) : <String, dynamic>{..._extra, ..._$StaffHomeSceneUserCatToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  StaffHomeSceneUserCat _withExtra(Map<String, dynamic> extra) {
    return StaffHomeSceneUserCat(
      category_id: category_id,
      name: name,
      icon: icon,
      color: color,
      extra: extra,
    );
  }

  StaffHomeSceneUserCat copyWith({
    int? category_id,
    String? name,
    String? icon,
    String? color,
  }) {
    return StaffHomeSceneUserCat(
      category_id: category_id ?? this.category_id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      color: color ?? this.color,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'category_id':
        return category_id;
      case 'name':
        return name;
      case 'icon':
        return icon;
      case 'color':
        return color;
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

