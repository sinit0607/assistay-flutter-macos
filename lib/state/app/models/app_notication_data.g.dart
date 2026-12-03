// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_notication_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppNoticationData _$AppNoticationDataFromJson(Map<String, dynamic> json) =>
    AppNoticationData(
      id: json['id'] == null ? 0 : _anyToInt(json['id']),
      request_id: json['request_id'] == null
          ? 0
          : _anyToInt(json['request_id']),
      kind: json['kind'] == null ? '' : _anyToString(json['kind']),
      title: json['title'] == null ? '' : _anyToString(json['title']),
      body: json['body'] == null ? '' : _anyToString(json['body']),
      read_at: json['read_at'] ?? null,
      created_at: json['created_at'] == null
          ? ''
          : _anyToString(json['created_at']),
    );

Map<String, dynamic> _$AppNoticationDataToJson(AppNoticationData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'request_id': instance.request_id,
      'kind': instance.kind,
      'title': instance.title,
      'body': instance.body,
      'read_at': instance.read_at,
      'created_at': instance.created_at,
    };
