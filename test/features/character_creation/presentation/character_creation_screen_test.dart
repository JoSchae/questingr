import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:questingr/core/di/providers.dart';
import 'package:questingr/core/error/result.dart';
import 'package:questingr/data/models/ability_scores.dart';
import 'package:questingr/data/models/character.dart';
import 'package:questingr/data/models/currency.dart';
import 'package:questingr/data/models/hit_points.dart';
import 'package:questingr/data/models/skill_entry.dart';
import 'package:questingr/data/models/srd_entry.dart';
import 'package:questingr/data/models/srd_ref.dart';
import 'package:questingr/data/repositories/character_repository.dart';
import 'package:questingr/data/repositories/content_repository.dart';
import 'package:questingr/features/character_creation/presentation/character_creation_controller.dart';
import 'package:questingr/features/character_creation/presentation/character_creation_screen.dart';

const _classEntries = <SrdEntry>[
  SrdEntry(
    category: 'classes',
    srdIndex: 'wizard',
    name: 'Wizard',
    payload: {
      'hit_die': 6,
      'proficiency_choices': [
        {
          'type': 'proficiencies',
          'choose': 1,
          'from': {
            'options': [
              {'item': {'index': 'skill-arcana'}},
            ],
          },
        },
      ],
    },
  ),
  SrdEntry(
    category: 'classes',
    srdIndex: 'barbarian',
    name: 'Barbarian',
    payload: {
      'hit_die': 12,
      'proficiency_choices': [
        {
          'type': 'proficiencies',
          'choose': 2,
          'from': {
            'options': [
              {'item': {'index': 'skill-athletics'}},
              {'item': {'index': 'skill-survival'}},
            ],
          },
        },
      ],
    },
  ),
  SrdEntry(
    category: 'classes',
    srdIndex: 'rogue',
    name: 'Rogue',
    payload: {'hit_die': 8},
  ),
];

void main() {
  testWidgets('changing class filters skills to the new class proficiencies',
      (tester) async {
    final container = await _pumpScreen(
      tester,
      character: _buildCharacter(),
    );
    await _advanceTo(tester, 2);

    await tester.tap(find.text('Barbarian'));
    await tester.pumpAndSettle();

    final skills = container
        .read(creationDraftProvider)
        .draft!
        .skills
        .map((skill) => skill.skillId)
        .toSet();
    expect(skills, <String>{'athletics'});
  });

  testWidgets('changing to a class without proficiency choices keeps skills',
      (tester) async {
    final container = await _pumpScreen(
      tester,
      character: _buildCharacter(),
    );
    await _advanceTo(tester, 2);

    await tester.tap(find.text('Rogue'));
    await tester.pumpAndSettle();

    final skills = container
        .read(creationDraftProvider)
        .draft!
        .skills
        .map((skill) => skill.skillId)
        .toSet();
    expect(skills, <String>{'arcana', 'athletics'});
  });

  testWidgets('currency rejects negative input and stores valid input',
      (tester) async {
    final container = await _pumpScreen(tester);
    await _advanceTo(tester, 5);
    final gpField = find.widgetWithText(TextFormField, 'GP');

    await tester.enterText(gpField, '-3');
    await tester.pump();

    expect(container.read(creationDraftProvider).draft!.currency.gp, 0);
    expect(find.text('Enter a non-negative whole number'), findsOneWidget);

    await tester.enterText(gpField, '42');
    await tester.pumpAndSettle();

    expect(container.read(creationDraftProvider).draft!.currency.gp, 42);
    expect(find.text('Enter a non-negative whole number'), findsNothing);

    await tester.enterText(gpField, '');
    await tester.pumpAndSettle();

    expect(container.read(creationDraftProvider).draft!.currency.gp, 0);
  });

  testWidgets('currency controllers initialize from an edited character',
      (tester) async {
    await _pumpScreen(
      tester,
      character: _buildCharacter(
        currency: const Currency(cp: 12, sp: 7, ep: 1, gp: 25, pp: 2),
      ),
    );
    await _advanceTo(tester, 5);

    final gpField = find.widgetWithText(TextFormField, 'GP');
    expect(gpField, findsOneWidget);
    final field = tester.widget<TextFormField>(gpField);
    expect(field.controller?.text, '25');
  });
}

Future<ProviderContainer> _pumpScreen(
  WidgetTester tester, {
  Character? character,
}) async {
  final container = ProviderContainer(
    overrides: [
      characterRepositoryProvider.overrideWithValue(
        _FakeCharacterRepository(character),
      ),
      contentRepositoryProvider.overrideWithValue(
        const _FakeContentRepository(),
      ),
    ],
  );
  addTearDown(container.dispose);

  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        home: CharacterCreationScreen(editCharacterId: character?.id),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return container;
}

Future<void> _advanceTo(WidgetTester tester, int step) async {
  for (var index = 0; index < step; index++) {
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
  }
}

Character _buildCharacter({List<SkillEntry>? skills, Currency? currency}) {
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
      strength: 15,
      dexterity: 14,
      constitution: 13,
      intelligence: 12,
      wisdom: 10,
      charisma: 8,
    ),
    hitPoints: const HitPoints(max: 32, current: 25),
    skills: skills ??
        const <SkillEntry>[
          SkillEntry(skillId: 'arcana'),
          SkillEntry(skillId: 'athletics'),
        ],
    currency: currency ?? const Currency(),
    createdAt: timestamp,
    updatedAt: timestamp,
  );
}

class _FakeCharacterRepository implements CharacterRepository {
  const _FakeCharacterRepository(this.character);

  final Character? character;

  @override
  Stream<List<Character>> watchAll() => Stream.value(const <Character>[]);

  @override
  Future<Result<Character>> getById(String id) async {
    final character = this.character;
    if (character == null) {
      return const Err(NotFoundError('Character not found'));
    }
    return Ok(character);
  }

  @override
  Future<Result<Character>> save(Character character) async => Ok(character);

  @override
  Future<Result<void>> delete(String id) async => const Ok(null);
}

class _FakeContentRepository implements ContentRepository {
  const _FakeContentRepository();

  @override
  Future<Result<List<SrdEntry>>> entries(String category) async =>
      Ok<List<SrdEntry>>(
        category == 'classes' ? _classEntries : const <SrdEntry>[],
      );

  @override
  Future<Result<List<SrdEntry>>> search(String query, String category) async =>
      const Ok<List<SrdEntry>>([]);

  @override
  Future<Result<int>> seedIfEmpty() async => const Ok<int>(0);
}
