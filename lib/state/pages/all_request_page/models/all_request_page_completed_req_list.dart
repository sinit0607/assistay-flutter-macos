import 'package:json_annotation/json_annotation.dart';

part 'all_request_page_completed_req_list.g.dart';

@JsonSerializable(explicitToJson: true)
class AllRequestPageCompletedReqList {
  final Object? id;
  final Object? completed_at;
  final Object? label;
  final Object? category_icon;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = AllRequestPageCompletedReqList();

  const AllRequestPageCompletedReqList({
    this.id = null,
    this.completed_at = null,
    this.label = null,
    this.category_icon = null,
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory AllRequestPageCompletedReqList.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$AllRequestPageCompletedReqListFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static AllRequestPageCompletedReqList fromJsonValue(Object? value) {
    if (value is AllRequestPageCompletedReqList) return value;
    if (value is Map) {
      final nested = ['id', 'completed_at', 'label', 'category_icon'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return AllRequestPageCompletedReqList.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return AllRequestPageCompletedReqList.fromJson(value);
    }
    if (value is Map) {
      return AllRequestPageCompletedReqList.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return AllRequestPageCompletedReqList.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return AllRequestPageCompletedReqList.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    return AllRequestPageCompletedReqList.empty;
  }

  static List<AllRequestPageCompletedReqList> listFromJsonValue(Object? value) {
    if (value is List<AllRequestPageCompletedReqList>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(AllRequestPageCompletedReqList.fromJsonValue).toList();
    }
    if (value is Map || value is AllRequestPageCompletedReqList) {
      final single = AllRequestPageCompletedReqList.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <AllRequestPageCompletedReqList>[single];
      }
    }
    return const <AllRequestPageCompletedReqList>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$AllRequestPageCompletedReqListToJson(this) : <String, dynamic>{..._extra, ..._$AllRequestPageCompletedReqListToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  AllRequestPageCompletedReqList _withExtra(Map<String, dynamic> extra) {
    return AllRequestPageCompletedReqList(
      id: id,
      completed_at: completed_at,
      label: label,
      category_icon: category_icon,
      extra: extra,
    );
  }

  AllRequestPageCompletedReqList copyWith({
    Object? id,
    Object? completed_at,
    Object? label,
    Object? category_icon,
  }) {
    return AllRequestPageCompletedReqList(
      id: id ?? this.id,
      completed_at: completed_at ?? this.completed_at,
      label: label ?? this.label,
      category_icon: category_icon ?? this.category_icon,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'id':
        return id;
      case 'completed_at':
        return completed_at;
      case 'label':
        return label;
      case 'category_icon':
        return category_icon;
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

