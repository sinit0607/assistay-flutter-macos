// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_staff_new_category_list_array_object.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddStaffNewCategoryListArrayObjectCurrentIndex
_$AddStaffNewCategoryListArrayObjectCurrentIndexFromJson(
  Map<String, dynamic> json,
) => AddStaffNewCategoryListArrayObjectCurrentIndex(
  is_checked: json['is_checked'] ?? null,
);

Map<String, dynamic> _$AddStaffNewCategoryListArrayObjectCurrentIndexToJson(
  AddStaffNewCategoryListArrayObjectCurrentIndex instance,
) => <String, dynamic>{'is_checked': instance.is_checked};

AddStaffNewCategoryListArrayObject _$AddStaffNewCategoryListArrayObjectFromJson(
  Map<String, dynamic> json,
) => AddStaffNewCategoryListArrayObject(
  is_checked: json['is_checked'] ?? null,
  name: json['name'] ?? null,
  id: json['id'] ?? null,
  Current_Index: json['Current Index'] == null
      ? AddStaffNewCategoryListArrayObjectCurrentIndex.empty
      : AddStaffNewCategoryListArrayObjectCurrentIndex.fromJsonValue(
          json['Current Index'],
        ),
);

Map<String, dynamic> _$AddStaffNewCategoryListArrayObjectToJson(
  AddStaffNewCategoryListArrayObject instance,
) => <String, dynamic>{
  'is_checked': instance.is_checked,
  'name': instance.name,
  'id': instance.id,
  'Current Index': instance.Current_Index.toJson(),
};
