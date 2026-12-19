import 'package:freezed_annotation/freezed_annotation.dart';

import '../../core/constants/app_constants.dart';
import 'ability_scores.dart';
import 'currency.dart';
import 'hit_points.dart';
import 'inventory_item.dart';
import 'skill_entry.dart';
import 'spellcasting.dart';
import 'srd_ref.dart';
import 'sync_status.dart';

part 'character.freezed.dart';
part 'character.g.dart';

/// The phase-1 aggregate root. Immutable; every change goes through
/// [CharacterRepository.save].
///
/// Forward-compatible by construction: UUID id, timestamps, [version] and
/// [syncStatus] exist from day 1 for the future remote/sync phase, and
/// [schemaVersion] gates model migrations.
@freezed
abstract class Character with _$Character {
  const factory Character({
    required String id,
    required String name,
    String? portraitKey,
    SrdRef? race,
    SrdRef? subrace,
    required SrdRef characterClass,
    SrdRef? background,
    String? alignment,
    @Default(1) int level,
    @Default(0) int xp,
    required AbilityScores abilityScores,
    @Default(false) bool inspiration,
    required HitPoints hitPoints,
    @Default(10) int armorClass,
    @Default(30) int speed,
    @Default([]) List<SkillEntry> skills,
    Spellcasting? spellcasting,
    @Default([]) List<SrdRef> feats,
    @Default([]) List<InventoryItem> equipment,
    @Default(Currency()) Currency currency,
    @Default('') String backstory,
    @Default('') String notes,
    @Default(characterSchemaVersion) int schemaVersion,
    required DateTime createdAt,
    required DateTime updatedAt,
    @Default(1) int version,
    @Default(SyncStatus.clean) SyncStatus syncStatus,
  }) = _Character;

  factory Character.fromJson(Map<String, dynamic> json) =>
      _$CharacterFromJson(json);

  const Character._();

  int get proficiencyBonus => 2 + ((level - 1) ~/ 4);

  /// Marks the entity as locally modified (used by the future sync layer).
  Character touch() => copyWith(
        updatedAt: DateTime.now(),
        version: version + 1,
        syncStatus: SyncStatus.dirty,
      );
}
