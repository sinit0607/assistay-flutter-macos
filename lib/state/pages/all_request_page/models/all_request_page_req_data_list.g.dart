// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'all_request_page_req_data_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AllRequestPageReqDataList _$AllRequestPageReqDataListFromJson(
  Map<String, dynamic> json,
) => AllRequestPageReqDataList(
  id: json['id'] ?? null,
  accepted_by_name: json['accepted_by_name'] ?? null,
  created_at: json['created_at'] ?? null,
  label: json['label'] ?? null,
  category_icon: json['category_icon'] ?? null,
);

Map<String, dynamic> _$AllRequestPageReqDataListToJson(
  AllRequestPageReqDataList instance,
) => <String, dynamic>{
  'id': instance.id,
  'accepted_by_name': instance.accepted_by_name,
  'created_at': instance.created_at,
  'label': instance.label,
  'category_icon': instance.category_icon,
};
