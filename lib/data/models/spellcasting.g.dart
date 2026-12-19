// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spellcasting.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SpellSlotTrack _$SpellSlotTrackFromJson(Map<String, dynamic> json) =>
    _SpellSlotTrack(
      level: (json['level'] as num).toInt(),
      total: (json['total'] as num?)?.toInt() ?? 0,
      used: (json['used'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$SpellSlotTrackToJson(_SpellSlotTrack instance) =>
    <String, dynamic>{
      'level': instance.level,
      'total': instance.total,
      'used': instance.used,
    };

_Spellcasting _$SpellcastingFromJson(Map<String, dynamic> json) =>
    _Spellcasting(
      ability: json['ability'] as String,
      slots:
          (json['slots'] as List<dynamic>?)
              ?.map((e) => SpellSlotTrack.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      knownSpells:
          (json['knownSpells'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      preparedSpells:
          (json['preparedSpells'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$SpellcastingToJson(_Spellcasting instance) =>
    <String, dynamic>{
      'ability': instance.ability,
      'slots': instance.slots,
      'knownSpells': instance.knownSpells,
      'preparedSpells': instance.preparedSpells,
    };
