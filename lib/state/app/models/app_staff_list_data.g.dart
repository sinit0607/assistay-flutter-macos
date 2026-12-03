// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_staff_list_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppStaffListData _$AppStaffListDataFromJson(Map<String, dynamic> json) =>
    AppStaffListData(
      display_name: json['display_name'] ?? null,
      is_active: json['is_active'] ?? null,
      categories: json['categories'] ?? null,
      username: json['username'] ?? null,
      phone: json['phone'] ?? null,
      id: json['id'] ?? null,
      category_id: json['category_id'] ?? null,
      name: json['name'] ?? null,
    );

Map<String, dynamic> _$AppStaffListDataToJson(AppStaffListData instance) =>
    <String, dynamic>{
      'display_name': instance.display_name,
      'is_active': instance.is_active,
      'categories': instance.categories,
      'username': instance.username,
      'phone': instance.phone,
      'id': instance.id,
      'category_id': instance.category_id,
      'name': instance.name,
    };
