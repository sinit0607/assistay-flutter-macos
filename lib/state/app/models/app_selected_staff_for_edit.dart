import 'package:json_annotation/json_annotation.dart';

part 'app_selected_staff_for_edit.g.dart';

@JsonSerializable(explicitToJson: true)
class AppSelectedStaffForEditCategoriesItem {
  final Object? name;
  final Object? category_id;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = AppSelectedStaffForEditCategoriesItem();

  const AppSelectedStaffForEditCategoriesItem({
    this.name = null,
    this.category_id = null,
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory AppSelectedStaffForEditCategoriesItem.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$AppSelectedStaffForEditCategoriesItemFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static AppSelectedStaffForEditCategoriesItem fromJsonValue(Object? value) {
    if (value is AppSelectedStaffForEditCategoriesItem) return value;
    if (value is Map) {
      final nested = ['name', 'category_id'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return AppSelectedStaffForEditCategoriesItem.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return AppSelectedStaffForEditCategoriesItem.fromJson(value);
    }
    if (value is Map) {
      return AppSelectedStaffForEditCategoriesItem.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return AppSelectedStaffForEditCategoriesItem.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return AppSelectedStaffForEditCategoriesItem.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    return AppSelectedStaffForEditCategoriesItem.empty;
  }

  static List<AppSelectedStaffForEditCategoriesItem> listFromJsonValue(Object? value) {
    if (value is List<AppSelectedStaffForEditCategoriesItem>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(AppSelectedStaffForEditCategoriesItem.fromJsonValue).toList();
    }
    if (value is Map || value is AppSelectedStaffForEditCategoriesItem) {
      final single = AppSelectedStaffForEditCategoriesItem.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <AppSelectedStaffForEditCategoriesItem>[single];
      }
    }
    return const <AppSelectedStaffForEditCategoriesItem>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$AppSelectedStaffForEditCategoriesItemToJson(this) : <String, dynamic>{..._extra, ..._$AppSelectedStaffForEditCategoriesItemToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  AppSelectedStaffForEditCategoriesItem _withExtra(Map<String, dynamic> extra) {
    return AppSelectedStaffForEditCategoriesItem(
      name: name,
      category_id: category_id,
      extra: extra,
    );
  }

  AppSelectedStaffForEditCategoriesItem copyWith({
    Object? name,
    Object? category_id,
  }) {
    return AppSelectedStaffForEditCategoriesItem(
      name: name ?? this.name,
      category_id: category_id ?? this.category_id,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'name':
        return name;
      case 'category_id':
        return category_id;
      default:
        return null;
    }
  }
}

@JsonSerializable(explicitToJson: true)
class AppSelectedStaffForEdit {
  final Object? display_name;
  @JsonKey(name: 'categories', fromJson: _anyToAppSelectedStaffForEditCategoriesItemList)
  final List<AppSelectedStaffForEditCategoriesItem> categories;
  final Object? username;
  final Object? phone;
  final Object? is_active;
  final Object? id;
  final Object? category_id;
  final Object? name;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = AppSelectedStaffForEdit();

  const AppSelectedStaffForEdit({
    this.display_name = null,
    this.categories = const [],
    this.username = null,
    this.phone = null,
    this.is_active = null,
    this.id = null,
    this.category_id = null,
    this.name = null,
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory AppSelectedStaffForEdit.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$AppSelectedStaffForEditFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static AppSelectedStaffForEdit fromJsonValue(Object? value) {
    if (value is AppSelectedStaffForEdit) return value;
    if (value is Map) {
      final nested = ['display_name', 'categories', 'username', 'phone', 'is_active', 'id', 'category_id', 'name'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return AppSelectedStaffForEdit.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return AppSelectedStaffForEdit.fromJson(value);
    }
    if (value is Map) {
      return AppSelectedStaffForEdit.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return AppSelectedStaffForEdit.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return AppSelectedStaffForEdit.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    return AppSelectedStaffForEdit.empty;
  }

  static List<AppSelectedStaffForEdit> listFromJsonValue(Object? value) {
    if (value is List<AppSelectedStaffForEdit>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(AppSelectedStaffForEdit.fromJsonValue).toList();
    }
    if (value is Map || value is AppSelectedStaffForEdit) {
      final single = AppSelectedStaffForEdit.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <AppSelectedStaffForEdit>[single];
      }
    }
    return const <AppSelectedStaffForEdit>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$AppSelectedStaffForEditToJson(this) : <String, dynamic>{..._extra, ..._$AppSelectedStaffForEditToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  AppSelectedStaffForEdit _withExtra(Map<String, dynamic> extra) {
    return AppSelectedStaffForEdit(
      display_name: display_name,
      categories: categories,
      username: username,
      phone: phone,
      is_active: is_active,
      id: id,
      category_id: category_id,
      name: name,
      extra: extra,
    );
  }

  AppSelectedStaffForEdit copyWith({
    Object? display_name,
    List<AppSelectedStaffForEditCategoriesItem>? categories,
    Object? username,
    Object? phone,
    Object? is_active,
    Object? id,
    Object? category_id,
    Object? name,
  }) {
    return AppSelectedStaffForEdit(
      display_name: display_name ?? this.display_name,
      categories: categories ?? this.categories,
      username: username ?? this.username,
      phone: phone ?? this.phone,
      is_active: is_active ?? this.is_active,
      id: id ?? this.id,
      category_id: category_id ?? this.category_id,
      name: name ?? this.name,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'display_name':
        return display_name;
      case 'categories':
        return categories;
      case 'username':
        return username;
      case 'phone':
        return phone;
      case 'is_active':
        return is_active;
      case 'id':
        return id;
      case 'category_id':
        return category_id;
      case 'name':
        return name;
      default:
        return null;
    }
  }
}

List<AppSelectedStaffForEditCategoriesItem> _anyToAppSelectedStaffForEditCategoriesItemList(Object? value) {
  return AppSelectedStaffForEditCategoriesItem.listFromJsonValue(value);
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

