// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_req_count_sammary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppReqCountSammary _$AppReqCountSammaryFromJson(Map<String, dynamic> json) =>
    AppReqCountSammary(
      all: json['all'] == null ? 0 : _anyToInt(json['all']),
      pending: json['pending'] == null ? 0 : _anyToInt(json['pending']),
      accepted: json['accepted'] == null ? 0 : _anyToInt(json['accepted']),
      completed: json['completed'] == null ? 0 : _anyToInt(json['completed']),
      cancelled: json['cancelled'] == null ? 0 : _anyToInt(json['cancelled']),
    );

Map<String, dynamic> _$AppReqCountSammaryToJson(AppReqCountSammary instance) =>
    <String, dynamic>{
      'all': instance.all,
      'pending': instance.pending,
      'accepted': instance.accepted,
      'completed': instance.completed,
      'cancelled': instance.cancelled,
    };
