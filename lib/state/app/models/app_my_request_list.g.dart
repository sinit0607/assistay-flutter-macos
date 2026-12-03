// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_my_request_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppMyRequestList _$AppMyRequestListFromJson(Map<String, dynamic> json) =>
    AppMyRequestList(
      status: json['status'] ?? null,
      id: json['id'] ?? null,
      created_at: json['created_at'] ?? null,
      category_icon: json['category_icon'] ?? null,
      category: json['category'] ?? null,
      room: json['room'] ?? null,
      label: json['label'] ?? null,
      requester: json['requester'] ?? null,
      accepted_at: json['accepted_at'] ?? null,
      note: json['note'] ?? null,
    );

Map<String, dynamic> _$AppMyRequestListToJson(AppMyRequestList instance) =>
    <String, dynamic>{
      'status': instance.status,
      'id': instance.id,
      'created_at': instance.created_at,
      'category_icon': instance.category_icon,
      'category': instance.category,
      'room': instance.room,
      'label': instance.label,
      'requester': instance.requester,
      'accepted_at': instance.accepted_at,
      'note': instance.note,
    };
