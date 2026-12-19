import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/di/providers.dart';
import '../../../../core/error/result.dart';
import '../../../../core/utils/id.dart';
import '../../../../data/models/ability_scores.dart';
import '../../../../data/models/character.dart';
import '../../../../data/models/hit_points.dart';
import '../../../../data/models/srd_ref.dart';

part 'character_creation_controller.g.dart';

class CreationState {
  const CreationState({this.draft});
  final Character? draft;

  CreationState copyWith({Character? draft}) => CreationState(draft: draft);
}

/// Holds the in-progress character draft across the creation steps.
@riverpod
class CreationDraft extends _$CreationDraft {
  @override
  CreationState build() => const CreationState();

  Future<void> startNew() async {
    final now = DateTime.now();
    state = CreationState(
      draft: Character(
        id: newId(),
        name: '',
        characterClass:
            const SrdRef(category: 'classes', index: '', name: '— choose —'),
        abilityScores: const AbilityScores(
          strength: 10, dexterity: 10, constitution: 10,
          intelligence: 10, wisdom: 10, charisma: 10,
        ),
        hitPoints: HitPoints.full(1),
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  Future<bool> startEdit(String id) async {
    final r = await ref.read(characterRepositoryProvider).getById(id);
    return r.fold(
      (c) {
        state = CreationState(draft: c);
        return true;
      },
      (_) => false,
    );
  }

  void update(Character Function(Character c) f) {
    final d = state.draft;
    if (d != null) state = state.copyWith(draft: f(d));
  }

  Result<Character> validate() {
    final d = state.draft;
    if (d == null) return Err(const ValidationError('Nothing to save'));
    if (d.name.trim().isEmpty) {
      return Err(const ValidationError('Name is required'));
    }
    if (d.race == null) return Err(const ValidationError('Choose a race'));
    if (d.characterClass.index.isEmpty) {
      return Err(const ValidationError('Choose a class'));
    }
    if (d.currency.cp < 0 ||
        d.currency.sp < 0 ||
        d.currency.ep < 0 ||
        d.currency.gp < 0 ||
        d.currency.pp < 0) {
      return Err(const ValidationError('Currency cannot be negative'));
    }
    return Ok(d);
  }

  Future<Result<Character>> save() async {
    final v = validate();
    final d = v.valueOrNull;
    if (d == null) return v;
    return ref
        .read(characterRepositoryProvider)
        .save(d.copyWith(name: d.name.trim()));
  }
}
