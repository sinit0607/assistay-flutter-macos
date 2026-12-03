// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'new_request_quick_options.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NewRequestQuickOptionsCurrentIndex _$NewRequestQuickOptionsCurrentIndexFromJson(
  Map<String, dynamic> json,
) => NewRequestQuickOptionsCurrentIndex(
  is_selected: json['is_selected'] ?? null,
);

Map<String, dynamic> _$NewRequestQuickOptionsCurrentIndexToJson(
  NewRequestQuickOptionsCurrentIndex instance,
) => <String, dynamic>{'is_selected': instance.is_selected};

NewRequestQuickOptions _$NewRequestQuickOptionsFromJson(
  Map<String, dynamic> json,
) => NewRequestQuickOptions(
  name: json['name'] == null ? '' : _anyToString(json['name']),
  is_selected: json['is_selected'] == null
      ? ''
      : _anyToString(json['is_selected']),
  Current_Index: json['Current Index'] == null
      ? NewRequestQuickOptionsCurrentIndex.empty
      : NewRequestQuickOptionsCurrentIndex.fromJsonValue(json['Current Index']),
);

Map<String, dynamic> _$NewRequestQuickOptionsToJson(
  NewRequestQuickOptions instance,
) => <String, dynamic>{
  'name': instance.name,
  'is_selected': instance.is_selected,
  'Current Index': instance.Current_Index.toJson(),
};
