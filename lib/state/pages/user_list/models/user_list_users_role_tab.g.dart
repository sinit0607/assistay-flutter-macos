// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_list_users_role_tab.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserListUsersRoleTabCurrentIndex _$UserListUsersRoleTabCurrentIndexFromJson(
  Map<String, dynamic> json,
) => UserListUsersRoleTabCurrentIndex(is_selected: json['is_selected'] ?? null);

Map<String, dynamic> _$UserListUsersRoleTabCurrentIndexToJson(
  UserListUsersRoleTabCurrentIndex instance,
) => <String, dynamic>{'is_selected': instance.is_selected};

UserListUsersRoleTab _$UserListUsersRoleTabFromJson(
  Map<String, dynamic> json,
) => UserListUsersRoleTab(
  name: json['name'] == null ? '' : _anyToString(json['name']),
  value: json['value'] == null ? '' : _anyToString(json['value']),
  is_selected: json['is_selected'] == null
      ? false
      : _anyToBool(json['is_selected']),
  Current_Index: json['Current Index'] == null
      ? UserListUsersRoleTabCurrentIndex.empty
      : UserListUsersRoleTabCurrentIndex.fromJsonValue(json['Current Index']),
);

Map<String, dynamic> _$UserListUsersRoleTabToJson(
  UserListUsersRoleTab instance,
) => <String, dynamic>{
  'name': instance.name,
  'value': instance.value,
  'is_selected': instance.is_selected,
  'Current Index': instance.Current_Index.toJson(),
};
