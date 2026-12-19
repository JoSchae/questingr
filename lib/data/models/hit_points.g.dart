// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hit_points.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HitPoints _$HitPointsFromJson(Map<String, dynamic> json) => _HitPoints(
  max: (json['max'] as num).toInt(),
  current: (json['current'] as num?)?.toInt() ?? 0,
  temporary: (json['temporary'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$HitPointsToJson(_HitPoints instance) =>
    <String, dynamic>{
      'max': instance.max,
      'current': instance.current,
      'temporary': instance.temporary,
    };
