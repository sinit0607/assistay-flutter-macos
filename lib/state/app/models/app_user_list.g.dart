// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_user_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppUserList _$AppUserListFromJson(Map<String, dynamic> json) => AppUserList(
  id: json['id'] == null ? 0 : _anyToInt(json['id']),
  username: json['username'] == null ? '' : _anyToString(json['username']),
  display_name: json['display_name'] == null
      ? ''
      : _anyToString(json['display_name']),
  role: json['role'] == null ? '' : _anyToString(json['role']),
  phone: json['phone'] == null ? '' : _anyToString(json['phone']),
  is_active: json['is_active'] == null ? 0 : _anyToInt(json['is_active']),
  last_login_at: json['last_login_at'] == null
      ? ''
      : _anyToString(json['last_login_at']),
  created_at: json['created_at'] == null
      ? ''
      : _anyToString(json['created_at']),
);

Map<String, dynamic> _$AppUserListToJson(AppUserList instance) =>
    <String, dynamic>{
      'id': instance.id,
      'username': instance.username,
      'display_name': instance.display_name,
      'role': instance.role,
      'phone': instance.phone,
      'is_active': instance.is_active,
      'last_login_at': instance.last_login_at,
      'created_at': instance.created_at,
    };
