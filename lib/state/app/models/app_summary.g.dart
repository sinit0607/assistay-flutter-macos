// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppSummary _$AppSummaryFromJson(Map<String, dynamic> json) => AppSummary(
  newValue: json['new'] == null ? 0 : _anyToInt(json['new']),
  accepted: json['accepted'] == null ? 0 : _anyToInt(json['accepted']),
  done_today: json['done_today'] == null ? 0 : _anyToInt(json['done_today']),
);

Map<String, dynamic> _$AppSummaryToJson(AppSummary instance) =>
    <String, dynamic>{
      'new': instance.newValue,
      'accepted': instance.accepted,
      'done_today': instance.done_today,
    };
