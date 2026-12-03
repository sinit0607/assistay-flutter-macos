// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_attachedment_data_object.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppAttachedmentDataObject _$AppAttachedmentDataObjectFromJson(
  Map<String, dynamic> json,
) => AppAttachedmentDataObject(
  kind: json['kind'] == null ? '' : _anyToString(json['kind']),
  name: json['name'] == null ? '' : _anyToString(json['name']),
  url: json['url'] == null ? '' : _anyToString(json['url']),
  link: json['link'] ?? null,
);

Map<String, dynamic> _$AppAttachedmentDataObjectToJson(
  AppAttachedmentDataObject instance,
) => <String, dynamic>{
  'kind': instance.kind,
  'name': instance.name,
  'url': instance.url,
  'link': instance.link,
};
