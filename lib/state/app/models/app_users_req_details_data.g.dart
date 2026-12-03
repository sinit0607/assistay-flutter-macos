// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_users_req_details_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppUsersReqDetailsData _$AppUsersReqDetailsDataFromJson(
  Map<String, dynamic> json,
) => AppUsersReqDetailsData(
  created_at: json['created_at'] ?? null,
  category: json['category'] ?? null,
  accepted_by_name: json['accepted_by_name'] ?? null,
  status: json['status'] ?? null,
  note: json['note'] ?? null,
  room_id: json['room_id'] ?? null,
  room: json['room'] ?? null,
  requester: json['requester'] ?? null,
  accepted_at: json['accepted_at'] ?? null,
  id: json['id'] ?? null,
  category_icon: json['category_icon'] ?? null,
  label: json['label'] ?? null,
  accepted_by: json['accepted_by'] ?? null,
);

Map<String, dynamic> _$AppUsersReqDetailsDataToJson(
  AppUsersReqDetailsData instance,
) => <String, dynamic>{
  'created_at': instance.created_at,
  'category': instance.category,
  'accepted_by_name': instance.accepted_by_name,
  'status': instance.status,
  'note': instance.note,
  'room_id': instance.room_id,
  'room': instance.room,
  'requester': instance.requester,
  'accepted_at': instance.accepted_at,
  'id': instance.id,
  'category_icon': instance.category_icon,
  'label': instance.label,
  'accepted_by': instance.accepted_by,
};
