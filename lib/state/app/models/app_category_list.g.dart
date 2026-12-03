// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_category_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppCategoryList _$AppCategoryListFromJson(Map<String, dynamic> json) =>
    AppCategoryList(
      name: json['name'] ?? null,
      icon: json['icon'] ?? null,
      id: json['id'] ?? null,
      is_active: json['is_active'] ?? null,
      updated_at: json['updated_at'] ?? null,
    );

Map<String, dynamic> _$AppCategoryListToJson(AppCategoryList instance) =>
    <String, dynamic>{
      'name': instance.name,
      'icon': instance.icon,
      'id': instance.id,
      'is_active': instance.is_active,
      'updated_at': instance.updated_at,
    };
