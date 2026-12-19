import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:questingr/core/di/providers.dart';
import 'package:questingr/core/error/result.dart';
import 'package:questingr/data/models/ability_scores.dart';
import 'package:questingr/data/models/character.dart';
import 'package:questingr/data/models/hit_points.dart';
import 'package:questingr/data/models/srd_ref.dart';
import 'package:questingr/data/repositories/character_repository.dart';
import 'package:questingr/features/character_creation/presentation/character_creation_controller.dart';

void main() {
  test('startEdit returns false and leaves the draft null when not found',
      () async {
    final container = ProviderContainer(
      overrides: [
        characterRepositoryProvider.overrideWithValue(
          const _FakeRepository(
            Err(NotFoundError('Character not found')),
          ),
        ),
      ],
    );
    addTearDown(container.dispose);

    final ok = await container
        .read(creationDraftProvider.notifier)
        .startEdit('bad-id');

    expect(ok, isFalse);
    expect(container.read(creationDraftProvider).draft, isNull);
  });

  test('startEdit returns true and sets the draft when found', () async {
    final character = _buildCharacter();
    final container = ProviderContainer(
      overrides: [
        characterRepositoryProvider.overrideWithValue(
          _FakeRepository(Ok(character)),
        ),
      ],
    );
    addTearDown(container.dispose);

    final ok = await container
        .read(creationDraftProvider.notifier)
        .startEdit(character.id);

    expect(ok, isTrue);
    expect(container.read(creationDraftProvider).draft, character);
  });
}

class _FakeRepository implements CharacterRepository {
  const _FakeRepository(this.result);

  final Result<Character> result;

  @override
  Stream<List<Character>> watchAll() => Stream.value(const []);

  @override
  Future<Result<Character>> getById(String id) async => result;

  @override
  Future<Result<Character>> save(Character character) async => Ok(character);

  @override
  Future<Result<void>> delete(String id) async => const Ok(null);
}

Character _buildCharacter() {
  final timestamp = DateTime.utc(2024, 1, 2, 3, 4, 5);
  return Character(
    id: 'character-1',
    name: 'Aria',
    characterClass: const SrdRef(
      category: 'classes',
      index: 'wizard',
      name: 'Wizard',
    ),
    abilityScores: const AbilityScores(
      strength: 8,
      dexterity: 14,
      constitution: 12,
      intelligence: 17,
      wisdom: 13,
      charisma: 10,
    ),
    hitPoints: const HitPoints(max: 32, current: 25, temporary: 4),
    createdAt: timestamp,
    updatedAt: timestamp,
  );
}
