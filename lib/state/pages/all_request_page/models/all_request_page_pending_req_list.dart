import 'package:json_annotation/json_annotation.dart';

part 'all_request_page_pending_req_list.g.dart';

@JsonSerializable(explicitToJson: true)
class AllRequestPagePendingReqList {
  final Object? category_icon;
  final Object? id;
  final Object? accepted_by_name;
  final Object? created_at;
  final Object? label;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = AllRequestPagePendingReqList();

  const AllRequestPagePendingReqList({
    this.category_icon = null,
    this.id = null,
    this.accepted_by_name = null,
    this.created_at = null,
    this.label = null,
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory AllRequestPagePendingReqList.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$AllRequestPagePendingReqListFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static AllRequestPagePendingReqList fromJsonValue(Object? value) {
    if (value is AllRequestPagePendingReqList) return value;
    if (value is Map) {
      final nested = ['category_icon', 'id', 'accepted_by_name', 'created_at', 'label'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return AllRequestPagePendingReqList.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return AllRequestPagePendingReqList.fromJson(value);
    }
    if (value is Map) {
      return AllRequestPagePendingReqList.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return AllRequestPagePendingReqList.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return AllRequestPagePendingReqList.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    return AllRequestPagePendingReqList.empty;
  }

  static List<AllRequestPagePendingReqList> listFromJsonValue(Object? value) {
    if (value is List<AllRequestPagePendingReqList>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(AllRequestPagePendingReqList.fromJsonValue).toList();
    }
    if (value is Map || value is AllRequestPagePendingReqList) {
      final single = AllRequestPagePendingReqList.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <AllRequestPagePendingReqList>[single];
      }
    }
    return const <AllRequestPagePendingReqList>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$AllRequestPagePendingReqListToJson(this) : <String, dynamic>{..._extra, ..._$AllRequestPagePendingReqListToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  AllRequestPagePendingReqList _withExtra(Map<String, dynamic> extra) {
    return AllRequestPagePendingReqList(
      category_icon: category_icon,
      id: id,
      accepted_by_name: accepted_by_name,
      created_at: created_at,
      label: label,
      extra: extra,
    );
  }

  AllRequestPagePendingReqList copyWith({
    Object? category_icon,
    Object? id,
    Object? accepted_by_name,
    Object? created_at,
    Object? label,
  }) {
    return AllRequestPagePendingReqList(
      category_icon: category_icon ?? this.category_icon,
      id: id ?? this.id,
      accepted_by_name: accepted_by_name ?? this.accepted_by_name,
      created_at: created_at ?? this.created_at,
      label: label ?? this.label,
      extra: _extra,
    );
  }
  dynamic operator [](Object? key) {
    switch (key?.toString()) {
      case 'category_icon':
        return category_icon;
      case 'id':
        return id;
      case 'accepted_by_name':
        return accepted_by_name;
      case 'created_at':
        return created_at;
      case 'label':
        return label;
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

