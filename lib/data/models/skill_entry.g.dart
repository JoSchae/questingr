// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'skill_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SkillEntry _$SkillEntryFromJson(Map<String, dynamic> json) => _SkillEntry(
  skillId: json['skillId'] as String,
  proficiency:
      $enumDecodeNullable(_$ProficiencyEnumMap, json['proficiency']) ??
      Proficiency.proficient,
);

Map<String, dynamic> _$SkillEntryToJson(_SkillEntry instance) =>
    <String, dynamic>{
      'skillId': instance.skillId,
      'proficiency': _$ProficiencyEnumMap[instance.proficiency]!,
    };

const _$ProficiencyEnumMap = {
  Proficiency.none: 'none',
  Proficiency.proficient: 'proficient',
  Proficiency.expert: 'expert',
};
