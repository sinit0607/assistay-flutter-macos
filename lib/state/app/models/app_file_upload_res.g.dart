// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_file_upload_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppFileUploadResDataPayload _$AppFileUploadResDataPayloadFromJson(
  Map<String, dynamic> json,
) => AppFileUploadResDataPayload(
  kind: json['kind'] ?? null,
  name: json['name'] ?? null,
);

Map<String, dynamic> _$AppFileUploadResDataPayloadToJson(
  AppFileUploadResDataPayload instance,
) => <String, dynamic>{'kind': instance.kind, 'name': instance.name};

AppFileUploadResLink _$AppFileUploadResLinkFromJson(
  Map<String, dynamic> json,
) => AppFileUploadResLink(url: json['url'] ?? null);

Map<String, dynamic> _$AppFileUploadResLinkToJson(
  AppFileUploadResLink instance,
) => <String, dynamic>{'url': instance.url};

AppFileUploadRes _$AppFileUploadResFromJson(Map<String, dynamic> json) =>
    AppFileUploadRes(
      data: json['data'] == null
          ? AppFileUploadResDataPayload.empty
          : AppFileUploadResDataPayload.fromJsonValue(json['data']),
      link: json['link'] == null
          ? AppFileUploadResLink.empty
          : AppFileUploadResLink.fromJsonValue(json['link']),
    );

Map<String, dynamic> _$AppFileUploadResToJson(AppFileUploadRes instance) =>
    <String, dynamic>{
      'data': instance.data.toJson(),
      'link': instance.link.toJson(),
    };
