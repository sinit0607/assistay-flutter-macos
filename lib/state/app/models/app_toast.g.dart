// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_toast.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppToast _$AppToastFromJson(Map<String, dynamic> json) => AppToast(
  msg: json['msg'] == null ? '' : _anyToString(json['msg']),
  status: json['status'] == null ? '' : _anyToString(json['status']),
);

Map<String, dynamic> _$AppToastToJson(AppToast instance) => <String, dynamic>{
  'msg': instance.msg,
  'status': instance.status,
};
