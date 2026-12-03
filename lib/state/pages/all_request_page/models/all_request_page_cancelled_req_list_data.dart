import 'package:json_annotation/json_annotation.dart';

part 'all_request_page_cancelled_req_list_data.g.dart';

@JsonSerializable(explicitToJson: true)
class AllRequestPageCancelledReqListData {
  final Object? category_icon;
  final Object? id;
  final Object? cancelled_at;
  final Object? label;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, dynamic> _extra;

  static const empty = AllRequestPageCancelledReqListData();

  const AllRequestPageCancelledReqListData({
    this.category_icon = null,
    this.id = null,
    this.cancelled_at = null,
    this.label = null,
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) : _extra = extra;

  factory AllRequestPageCancelledReqListData.fromJson(Map<String, dynamic>? json) {
    final map = json ?? const <String, dynamic>{};
    final parsed = _$AllRequestPageCancelledReqListDataFromJson(map);
    if (map.isEmpty) return parsed;
    return parsed._withExtra(Map<String, dynamic>.from(map));
  }

  static AllRequestPageCancelledReqListData fromJsonValue(Object? value) {
    if (value is AllRequestPageCancelledReqListData) return value;
    if (value is Map) {
      final nested = ['category_icon', 'id', 'cancelled_at', 'label'].any(value.containsKey) ? null : (value['data'] ?? value['item'] ?? value['record'] ?? value['result']);
      if (nested != null && nested != value) {
        return AllRequestPageCancelledReqListData.fromJsonValue(nested);
      }
    }
    if (value is Map<String, dynamic>) {
      return AllRequestPageCancelledReqListData.fromJson(value);
    }
    if (value is Map) {
      return AllRequestPageCancelledReqListData.fromJson(Map<String, dynamic>.from(value));
    }
    if (value is List && value.isNotEmpty) {
      return AllRequestPageCancelledReqListData.fromJsonValue(value.first);
    }
    if (value != null) {
      try {
        final Object? converted = (value as dynamic).toJson();
        if (converted is Map && !identical(converted, value)) {
          return AllRequestPageCancelledReqListData.fromJsonValue(converted);
        }
      } catch (_) {}
    }
    return AllRequestPageCancelledReqListData.empty;
  }

  static List<AllRequestPageCancelledReqListData> listFromJsonValue(Object? value) {
    if (value is List<AllRequestPageCancelledReqListData>) return value;
    final source = _jsonListSource(value);
    if (source != null) {
      return source.map(AllRequestPageCancelledReqListData.fromJsonValue).toList();
    }
    if (value is Map || value is AllRequestPageCancelledReqListData) {
      final single = AllRequestPageCancelledReqListData.fromJsonValue(value);
      if (!single.qIsEmpty()) {
        return <AllRequestPageCancelledReqListData>[single];
      }
    }
    return const <AllRequestPageCancelledReqListData>[];
  }

  Map<String, dynamic> toJson() => _extra.isEmpty ? _$AllRequestPageCancelledReqListDataToJson(this) : <String, dynamic>{..._extra, ..._$AllRequestPageCancelledReqListDataToJson(this)};

  @override
  String toString() => toJson().toString();

  /// Read by qlib's qIsUnset: true when this holds only the field defaults.
  bool qIsEmpty() => identical(this, empty) || toString() == empty.toString();

  AllRequestPageCancelledReqListData _withExtra(Map<String, dynamic> extra) {
    return AllRequestPageCancelledReqListData(
      category_icon: category_icon,
      id: id,
      cancelled_at: cancelled_at,
      label: label,
      extra: extra,
    );
  }

  AllRequestPageCancelledReqListData copyWith({
    Object? category_icon,
    Object? id,
    Object? cancelled_at,
    Object? label,
  }) {
    return AllRequestPageCancelledReqListData(
      category_icon: category_icon ?? this.category_icon,
      id: id ?? this.id,
      cancelled_at: cancelled_at ?? this.cancelled_at,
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
      case 'cancelled_at':
        return cancelled_at;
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

