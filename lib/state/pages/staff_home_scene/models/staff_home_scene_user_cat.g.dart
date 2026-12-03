// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'staff_home_scene_user_cat.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StaffHomeSceneUserCat _$StaffHomeSceneUserCatFromJson(
  Map<String, dynamic> json,
) => StaffHomeSceneUserCat(
  category_id: json['category_id'] == null ? 0 : _anyToInt(json['category_id']),
  name: json['name'] == null ? '' : _anyToString(json['name']),
  icon: json['icon'] == null ? '' : _anyToString(json['icon']),
  color: json['color'] == null ? '' : _anyToString(json['color']),
);

Map<String, dynamic> _$StaffHomeSceneUserCatToJson(
  StaffHomeSceneUserCat instance,
) => <String, dynamic>{
  'category_id': instance.category_id,
  'name': instance.name,
  'icon': instance.icon,
  'color': instance.color,
};
