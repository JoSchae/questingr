// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ability_scores.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AbilityScores _$AbilityScoresFromJson(Map<String, dynamic> json) =>
    _AbilityScores(
      strength: (json['strength'] as num).toInt(),
      dexterity: (json['dexterity'] as num).toInt(),
      constitution: (json['constitution'] as num).toInt(),
      intelligence: (json['intelligence'] as num).toInt(),
      wisdom: (json['wisdom'] as num).toInt(),
      charisma: (json['charisma'] as num).toInt(),
    );

Map<String, dynamic> _$AbilityScoresToJson(_AbilityScores instance) =>
    <String, dynamic>{
      'strength': instance.strength,
      'dexterity': instance.dexterity,
      'constitution': instance.constitution,
      'intelligence': instance.intelligence,
      'wisdom': instance.wisdom,
      'charisma': instance.charisma,
    };
