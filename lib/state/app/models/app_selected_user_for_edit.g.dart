// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_selected_user_for_edit.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppSelectedUserForEdit _$AppSelectedUserForEditFromJson(
  Map<String, dynamic> json,
) => AppSelectedUserForEdit(
  username: json['username'] ?? null,
  display_name: json['display_name'] ?? null,
  role: json['role'] ?? null,
  is_active: json['is_active'] ?? null,
  id: json['id'] ?? null,
);

Map<String, dynamic> _$AppSelectedUserForEditToJson(
  AppSelectedUserForEdit instance,
) => <String, dynamic>{
  'username': instance.username,
  'display_name': instance.display_name,
  'role': instance.role,
  'is_active': instance.is_active,
  'id': instance.id,
};
