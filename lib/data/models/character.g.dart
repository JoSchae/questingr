// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'character.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Character _$CharacterFromJson(Map<String, dynamic> json) => _Character(
  id: json['id'] as String,
  name: json['name'] as String,
  portraitKey: json['portraitKey'] as String?,
  race: json['race'] == null
      ? null
      : SrdRef.fromJson(json['race'] as Map<String, dynamic>),
  subrace: json['subrace'] == null
      ? null
      : SrdRef.fromJson(json['subrace'] as Map<String, dynamic>),
  characterClass: SrdRef.fromJson(
    json['characterClass'] as Map<String, dynamic>,
  ),
  background: json['background'] == null
      ? null
      : SrdRef.fromJson(json['background'] as Map<String, dynamic>),
  alignment: json['alignment'] as String?,
  level: (json['level'] as num?)?.toInt() ?? 1,
  xp: (json['xp'] as num?)?.toInt() ?? 0,
  abilityScores: AbilityScores.fromJson(
    json['abilityScores'] as Map<String, dynamic>,
  ),
  inspiration: json['inspiration'] as bool? ?? false,
  hitPoints: HitPoints.fromJson(json['hitPoints'] as Map<String, dynamic>),
  armorClass: (json['armorClass'] as num?)?.toInt() ?? 10,
  speed: (json['speed'] as num?)?.toInt() ?? 30,
  skills:
      (json['skills'] as List<dynamic>?)
          ?.map((e) => SkillEntry.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  spellcasting: json['spellcasting'] == null
      ? null
      : Spellcasting.fromJson(json['spellcasting'] as Map<String, dynamic>),
  feats:
      (json['feats'] as List<dynamic>?)
          ?.map((e) => SrdRef.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  equipment:
      (json['equipment'] as List<dynamic>?)
          ?.map((e) => InventoryItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  currency: json['currency'] == null
      ? const Currency()
      : Currency.fromJson(json['currency'] as Map<String, dynamic>),
  backstory: json['backstory'] as String? ?? '',
  notes: json['notes'] as String? ?? '',
  schemaVersion:
      (json['schemaVersion'] as num?)?.toInt() ?? characterSchemaVersion,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  version: (json['version'] as num?)?.toInt() ?? 1,
  syncStatus:
      $enumDecodeNullable(_$SyncStatusEnumMap, json['syncStatus']) ??
      SyncStatus.clean,
);

Map<String, dynamic> _$CharacterToJson(_Character instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'portraitKey': instance.portraitKey,
      'race': instance.race,
      'subrace': instance.subrace,
      'characterClass': instance.characterClass,
      'background': instance.background,
      'alignment': instance.alignment,
      'level': instance.level,
      'xp': instance.xp,
      'abilityScores': instance.abilityScores,
      'inspiration': instance.inspiration,
      'hitPoints': instance.hitPoints,
      'armorClass': instance.armorClass,
      'speed': instance.speed,
      'skills': instance.skills,
      'spellcasting': instance.spellcasting,
      'feats': instance.feats,
      'equipment': instance.equipment,
      'currency': instance.currency,
      'backstory': instance.backstory,
      'notes': instance.notes,
      'schemaVersion': instance.schemaVersion,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'version': instance.version,
      'syncStatus': _$SyncStatusEnumMap[instance.syncStatus]!,
    };

const _$SyncStatusEnumMap = {
  SyncStatus.clean: 'clean',
  SyncStatus.dirty: 'dirty',
  SyncStatus.conflict: 'conflict',
};
