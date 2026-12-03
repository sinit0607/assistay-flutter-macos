// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_selected_staff_for_edit.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppSelectedStaffForEditCategoriesItem
_$AppSelectedStaffForEditCategoriesItemFromJson(Map<String, dynamic> json) =>
    AppSelectedStaffForEditCategoriesItem(
      name: json['name'] ?? null,
      category_id: json['category_id'] ?? null,
    );

Map<String, dynamic> _$AppSelectedStaffForEditCategoriesItemToJson(
  AppSelectedStaffForEditCategoriesItem instance,
) => <String, dynamic>{
  'name': instance.name,
  'category_id': instance.category_id,
};

AppSelectedStaffForEdit _$AppSelectedStaffForEditFromJson(
  Map<String, dynamic> json,
) => AppSelectedStaffForEdit(
  display_name: json['display_name'] ?? null,
  categories: json['categories'] == null
      ? const []
      : _anyToAppSelectedStaffForEditCategoriesItemList(json['categories']),
  username: json['username'] ?? null,
  phone: json['phone'] ?? null,
  is_active: json['is_active'] ?? null,
  id: json['id'] ?? null,
  category_id: json['category_id'] ?? null,
  name: json['name'] ?? null,
);

Map<String, dynamic> _$AppSelectedStaffForEditToJson(
  AppSelectedStaffForEdit instance,
) => <String, dynamic>{
  'display_name': instance.display_name,
  'categories': instance.categories.map((e) => e.toJson()).toList(),
  'username': instance.username,
  'phone': instance.phone,
  'is_active': instance.is_active,
  'id': instance.id,
  'category_id': instance.category_id,
  'name': instance.name,
};
