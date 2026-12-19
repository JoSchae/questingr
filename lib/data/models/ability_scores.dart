import 'package:freezed_annotation/freezed_annotation.dart';

import '../../core/utils/ability.dart';

part 'ability_scores.freezed.dart';
part 'ability_scores.g.dart';

@freezed
abstract class AbilityScores with _$AbilityScores {
  const factory AbilityScores({
    required int strength,
    required int dexterity,
    required int constitution,
    required int intelligence,
    required int wisdom,
    required int charisma,
  }) = _AbilityScores;

  factory AbilityScores.fromJson(Map<String, dynamic> json) =>
      _$AbilityScoresFromJson(json);

  const AbilityScores._();

  int get strengthModifier => abilityModifier(strength);
  int get dexterityModifier => abilityModifier(dexterity);
  int get constitutionModifier => abilityModifier(constitution);
  int get intelligenceModifier => abilityModifier(intelligence);
  int get wisdomModifier => abilityModifier(wisdom);
  int get charismaModifier => abilityModifier(charisma);

  int modifierOf(String ability) => switch (ability) {
        'str' || 'strength' => strengthModifier,
        'dex' || 'dexterity' => dexterityModifier,
        'con' || 'constitution' => constitutionModifier,
        'int' || 'intelligence' => intelligenceModifier,
        'wis' || 'wisdom' => wisdomModifier,
        'cha' || 'charisma' => charismaModifier,
        _ => throw ArgumentError('Unknown ability: $ability'),
      };

  static const List<String> all = ['str', 'dex', 'con', 'int', 'wis', 'cha'];
}
