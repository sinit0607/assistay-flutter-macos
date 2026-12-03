// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_room_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppRoomList _$AppRoomListFromJson(Map<String, dynamic> json) => AppRoomList(
  is_active: json['is_active'] ?? null,
  name: json['name'] ?? null,
  floor: json['floor'] ?? null,
  code: json['code'] ?? null,
  id: json['id'] ?? null,
);

Map<String, dynamic> _$AppRoomListToJson(AppRoomList instance) =>
    <String, dynamic>{
      'is_active': instance.is_active,
      'name': instance.name,
      'floor': instance.floor,
      'code': instance.code,
      'id': instance.id,
    };
