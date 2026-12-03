// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stuff_list_categories.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StuffListCategories _$StuffListCategoriesFromJson(Map<String, dynamic> json) =>
    StuffListCategories(
      category_id: json['category_id'] == null
          ? 0
          : _anyToInt(json['category_id']),
      name: json['name'] == null ? '' : _anyToString(json['name']),
      icon: json['icon'] == null ? '' : _anyToString(json['icon']),
      color: json['color'] == null ? '' : _anyToString(json['color']),
    );

Map<String, dynamic> _$StuffListCategoriesToJson(
  StuffListCategories instance,
) => <String, dynamic>{
  'category_id': instance.category_id,
  'name': instance.name,
  'icon': instance.icon,
  'color': instance.color,
};
