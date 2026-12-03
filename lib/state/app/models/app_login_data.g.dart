// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_login_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppLoginDataUser _$AppLoginDataUserFromJson(Map<String, dynamic> json) =>
    AppLoginDataUser(
      role: json['role'] ?? null,
      name: json['name'] ?? null,
      uid: json['uid'] ?? null,
    );

Map<String, dynamic> _$AppLoginDataUserToJson(AppLoginDataUser instance) =>
    <String, dynamic>{
      'role': instance.role,
      'name': instance.name,
      'uid': instance.uid,
    };

AppLoginData _$AppLoginDataFromJson(Map<String, dynamic> json) => AppLoginData(
  user: json['user'] == null
      ? AppLoginDataUser.empty
      : AppLoginDataUser.fromJsonValue(json['user']),
  token: json['token'] ?? null,
);

Map<String, dynamic> _$AppLoginDataToJson(AppLoginData instance) =>
    <String, dynamic>{'user': instance.user.toJson(), 'token': instance.token};
