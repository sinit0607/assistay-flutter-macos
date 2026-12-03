// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_selected_req_data_object.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppSelectedReqDataObject _$AppSelectedReqDataObjectFromJson(
  Map<String, dynamic> json,
) => AppSelectedReqDataObject(
  created_at: json['created_at'] ?? null,
  label: json['label'] ?? null,
  category: json['category'] ?? null,
  requester: json['requester'] ?? null,
  status: json['status'] ?? null,
  category_icon: json['category_icon'] ?? null,
  id: json['id'] ?? null,
  accepted_at: json['accepted_at'] ?? null,
  note: json['note'] ?? null,
);

Map<String, dynamic> _$AppSelectedReqDataObjectToJson(
  AppSelectedReqDataObject instance,
) => <String, dynamic>{
  'created_at': instance.created_at,
  'label': instance.label,
  'category': instance.category,
  'requester': instance.requester,
  'status': instance.status,
  'category_icon': instance.category_icon,
  'id': instance.id,
  'accepted_at': instance.accepted_at,
  'note': instance.note,
};
