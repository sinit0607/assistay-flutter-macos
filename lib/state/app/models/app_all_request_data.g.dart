// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_all_request_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppAllRequestData _$AppAllRequestDataFromJson(Map<String, dynamic> json) =>
    AppAllRequestData(
      id: json['id'] ?? null,
      created_at: json['created_at'] ?? null,
      status: json['status'] ?? null,
      category_icon: json['category_icon'] ?? null,
      label: json['label'] ?? null,
    );

Map<String, dynamic> _$AppAllRequestDataToJson(AppAllRequestData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'created_at': instance.created_at,
      'status': instance.status,
      'category_icon': instance.category_icon,
      'label': instance.label,
    };
