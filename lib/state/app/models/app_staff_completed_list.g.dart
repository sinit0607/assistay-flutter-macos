// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_staff_completed_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppStaffCompletedList _$AppStaffCompletedListFromJson(
  Map<String, dynamic> json,
) => AppStaffCompletedList(
  id: json['id'] == null ? 0 : _anyToInt(json['id']),
  status: json['status'] == null ? '' : _anyToString(json['status']),
  note: json['note'] ?? null,
  room_id: json['room_id'] == null ? 0 : _anyToInt(json['room_id']),
  room: json['room'] == null ? '' : _anyToString(json['room']),
  category_id: json['category_id'] == null ? 0 : _anyToInt(json['category_id']),
  category: json['category'] == null ? '' : _anyToString(json['category']),
  category_icon: json['category_icon'] == null
      ? ''
      : _anyToString(json['category_icon']),
  label: json['label'] == null ? '' : _anyToString(json['label']),
  accepted_by: json['accepted_by'] == null ? 0 : _anyToInt(json['accepted_by']),
  accepted_by_name: json['accepted_by_name'] == null
      ? ''
      : _anyToString(json['accepted_by_name']),
  created_at: json['created_at'] == null
      ? ''
      : _anyToString(json['created_at']),
  accepted_at: json['accepted_at'] == null
      ? ''
      : _anyToString(json['accepted_at']),
  completed_at: json['completed_at'] ?? null,
  cancelled_at: json['cancelled_at'] ?? null,
  requester_id: json['requester_id'] == null
      ? 0
      : _anyToInt(json['requester_id']),
  requester: json['requester'] == null ? '' : _anyToString(json['requester']),
  requester_phone: json['requester_phone'] == null
      ? ''
      : _anyToString(json['requester_phone']),
);

Map<String, dynamic> _$AppStaffCompletedListToJson(
  AppStaffCompletedList instance,
) => <String, dynamic>{
  'id': instance.id,
  'status': instance.status,
  'note': instance.note,
  'room_id': instance.room_id,
  'room': instance.room,
  'category_id': instance.category_id,
  'category': instance.category,
  'category_icon': instance.category_icon,
  'label': instance.label,
  'accepted_by': instance.accepted_by,
  'accepted_by_name': instance.accepted_by_name,
  'created_at': instance.created_at,
  'accepted_at': instance.accepted_at,
  'completed_at': instance.completed_at,
  'cancelled_at': instance.cancelled_at,
  'requester_id': instance.requester_id,
  'requester': instance.requester,
  'requester_phone': instance.requester_phone,
};
