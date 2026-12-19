import 'dart:async';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:questingr/core/error/result.dart';
import 'package:questingr/data/local/app_database.dart';
import 'package:questingr/data/local/local_character_repository.dart';
import 'package:questingr/data/models/ability_scores.dart';
import 'package:questingr/data/models/character.dart';
import 'package:questingr/data/models/currency.dart';
import 'package:questingr/data/models/hit_points.dart';
import 'package:questingr/data/models/inventory_item.dart';
import 'package:questingr/data/models/skill_entry.dart';
import 'package:questingr/data/models/spellcasting.dart';
import 'package:questingr/data/models/srd_ref.dart';
import 'package:questingr/data/models/sync_status.dart';

void main() {
  late AppDatabase db;
  late LocalCharacterRepository repository;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repository = LocalCharacterRepository(db);
  });

  tearDown(() async {
    await db.close();
  });

  test('save touches and reloads the complete character and inventory', () async {
    final character = _buildCharacter();

    final saveResult = await repository.save(character);

    expect(saveResult.isOk, isTrue, reason: saveResult.errorOrNull?.message);
    final saved = saveResult.valueOrNull!;
    expect(saved.version, character.version + 1);
    expect(saved.syncStatus, SyncStatus.dirty);

    final getResult = await repository.getById(character.id);
    expect(getResult.isOk, isTrue, reason: getResult.errorOrNull?.message);
    expect(getResult.valueOrNull, saved);

    final row = await db.characterRowById(character.id);
    expect(row?.version, saved.version);
    expect(row?.syncStatus, SyncStatus.dirty.name);

    final inventory = await db.inventoryOf(character.id);
    expect(inventory, hasLength(character.equipment.length));
    expect(
      inventory.map((item) => item.id).toSet(),
      character.equipment.map((item) => item.id).toSet(),
    );
  });

  test('watchAll emits the saved list and emits again after another save',
      () async {
    final firstSave = await repository.save(_buildCharacter());
    expect(firstSave.isOk, isTrue, reason: firstSave.errorOrNull?.message);

    final iterator = StreamIterator(repository.watchAll());
    try {
      final hasFirst = await iterator
          .moveNext()
          .timeout(const Duration(seconds: 5));
      expect(hasFirst, isTrue);
      final firstEmission = iterator.current;
      expect(firstEmission, hasLength(1));
      expect(firstEmission.single, firstSave.valueOrNull);

      final nextEmission = iterator.moveNext();
      final secondSave = await repository.save(
        firstEmission.single.copyWith(name: 'Aria Updated', level: 6),
      );
      expect(secondSave.isOk, isTrue, reason: secondSave.errorOrNull?.message);

      final hasSecond = await nextEmission.timeout(const Duration(seconds: 5));
      expect(hasSecond, isTrue);
      final secondEmission = iterator.current;
      expect(secondEmission, hasLength(1));
      expect(secondEmission.single, secondSave.valueOrNull);
      expect(secondEmission.single.name, 'Aria Updated');
    } finally {
      await iterator.cancel();
    }
  });

  test('saving the same id twice updates rather than duplicating the row',
      () async {
    final firstSave = await repository.save(_buildCharacter());
    expect(firstSave.isOk, isTrue, reason: firstSave.errorOrNull?.message);
    final first = firstSave.valueOrNull!;

    final secondSave = await repository.save(
      first.copyWith(name: 'Aria Updated', level: 6),
    );

    expect(secondSave.isOk, isTrue, reason: secondSave.errorOrNull?.message);
    final rows = await db.allCharacterRows();
    expect(rows, hasLength(1));
    expect(rows.single.id, first.id);
    expect(rows.single.name, 'Aria Updated');
    expect(rows.single.version, first.version + 1);

    final getResult = await repository.getById(first.id);
    expect(getResult.valueOrNull, secondSave.valueOrNull);
  });

  test('delete removes the character and reports NotFoundError afterwards',
      () async {
    final character = _buildCharacter();
    final saveResult = await repository.save(character);
    expect(saveResult.isOk, isTrue, reason: saveResult.errorOrNull?.message);

    final deleteResult = await repository.delete(character.id);

    expect(
      deleteResult.isOk,
      isTrue,
      reason: deleteResult.errorOrNull?.message,
    );
    final getResult = await repository.getById(character.id);
    expect(getResult.isErr, isTrue);
    expect(getResult.errorOrNull, isA<NotFoundError>());
    expect(getResult.valueOrNull, isNull);
    expect(await db.characterRowById(character.id), isNull);
    expect(await db.inventoryOf(character.id), isEmpty);
  });

  test('inventory rows enforce character foreign keys', () async {
    await expectLater(
      db.upsertInventoryRow(
        InventoryItemRow(
          id: 'orphan-item',
          characterId: 'no-such-character',
          data: '{}',
          updatedAt: DateTime.utc(2024),
        ),
      ),
      throwsA(anything),
    );
  });

  test('watchAll skips corrupt rows and keeps the stream alive', () async {
    final firstSave = await repository.save(_buildCharacter());
    expect(firstSave.isOk, isTrue, reason: firstSave.errorOrNull?.message);
    await db.upsertCharacterRow(
      CharacterRow(
        id: 'corrupt-1',
        name: 'Broken',
        level: 1,
        classIndex: '',
        data: '{not-json',
        createdAt: DateTime.utc(2024),
        updatedAt: DateTime.utc(2024),
        version: 1,
        syncStatus: 'clean',
      ),
    );

    final iterator = StreamIterator(repository.watchAll());
    try {
      final hasFirst = await iterator
          .moveNext()
          .timeout(const Duration(seconds: 5));
      expect(hasFirst, isTrue);
      final firstEmission = iterator.current;
      expect(firstEmission, hasLength(1));
      expect(firstEmission.single.id, 'character-1');

      final nextEmission = iterator.moveNext();
      final secondSave = await repository.save(
        _buildCharacter().copyWith(
          id: 'character-2',
          name: 'Borin',
          equipment: const [],
        ),
      );
      expect(secondSave.isOk, isTrue, reason: secondSave.errorOrNull?.message);

      final hasSecond = await nextEmission.timeout(const Duration(seconds: 5));
      expect(hasSecond, isTrue);
      final secondEmission = iterator.current;
      expect(secondEmission, hasLength(2));
      expect(
        secondEmission.map((character) => character.id).toSet(),
        {'character-1', 'character-2'},
      );
    } finally {
      await iterator.cancel();
    }
  });

  test('delete also removes the portrait file', () async {
    final dir = await Directory.systemTemp.createTemp('questingr-test');
    try {
      final file = File('${dir.path}/portrait.png')
        ..writeAsBytesSync([1, 2, 3]);
      final character = _buildCharacter().copyWith(portraitKey: file.path);
      final saveResult = await repository.save(character);
      expect(
        saveResult.isOk,
        isTrue,
        reason: saveResult.errorOrNull?.message,
      );

      final deleteResult = await repository.delete(character.id);

      expect(
        deleteResult.isOk,
        isTrue,
        reason: deleteResult.errorOrNull?.message,
      );
      expect(await file.exists(), isFalse);
      expect(await db.characterRowById(character.id), isNull);
      expect(await db.inventoryOf(character.id), isEmpty);
    } finally {
      if (await dir.exists()) {
        await dir.delete(recursive: true);
      }
    }
  });

  test('delete succeeds when the portrait file is already gone', () async {
    final dir = await Directory.systemTemp.createTemp('questingr-test');
    try {
      final file = File('${dir.path}/missing-portrait.png');
      final character = _buildCharacter().copyWith(portraitKey: file.path);
      final saveResult = await repository.save(character);
      expect(
        saveResult.isOk,
        isTrue,
        reason: saveResult.errorOrNull?.message,
      );
      expect(await file.exists(), isFalse);

      final deleteResult = await repository.delete(character.id);

      expect(
        deleteResult.isOk,
        isTrue,
        reason: deleteResult.errorOrNull?.message,
      );
    } finally {
      if (await dir.exists()) {
        await dir.delete(recursive: true);
      }
    }
  });

  test('delete succeeds with no portrait (portraitKey null)', () async {
    final character = _buildCharacter().copyWith(portraitKey: null);
    final saveResult = await repository.save(character);
    expect(
      saveResult.isOk,
      isTrue,
      reason: saveResult.errorOrNull?.message,
    );
    expect(saveResult.valueOrNull?.portraitKey, isNull);

    final deleteResult = await repository.delete(character.id);

    expect(
      deleteResult.isOk,
      isTrue,
      reason: deleteResult.errorOrNull?.message,
    );
  });

  test('delete of an unknown id still returns Ok and does not throw',
      () async {
    final deleteResult = await repository.delete('no-such-id');

    expect(
      deleteResult.isOk,
      isTrue,
      reason: deleteResult.errorOrNull?.message,
    );
  });

  test('save deletes the superseded portrait file after a successful replace',
      () async {
    final dir = await Directory.systemTemp.createTemp('questingr-test');
    try {
      final oldFile = File('${dir.path}/old.png')
        ..writeAsBytesSync([1, 2, 3]);
      final newFile = File('${dir.path}/new.png')
        ..writeAsBytesSync([4, 5, 6]);
      final character = _buildCharacter().copyWith(portraitKey: oldFile.path);
      final firstSave = await repository.save(character);
      expect(
        firstSave.isOk,
        isTrue,
        reason: firstSave.errorOrNull?.message,
      );

      final secondSave = await repository.save(
        firstSave.valueOrNull!.copyWith(portraitKey: newFile.path),
      );

      expect(
        secondSave.isOk,
        isTrue,
        reason: secondSave.errorOrNull?.message,
      );
      expect(await oldFile.exists(), isFalse);
      expect(await newFile.exists(), isTrue);
      final getResult = await repository.getById(character.id);
      expect(getResult.valueOrNull!.portraitKey, newFile.path);
    } finally {
      if (await dir.exists()) {
        await dir.delete(recursive: true);
      }
    }
  });

  test('save keeps the portrait file when portraitKey is unchanged', () async {
    final dir = await Directory.systemTemp.createTemp('questingr-test');
    try {
      final file = File('${dir.path}/portrait.png')
        ..writeAsBytesSync([1, 2, 3]);
      final character = _buildCharacter().copyWith(portraitKey: file.path);
      final firstSave = await repository.save(character);
      expect(
        firstSave.isOk,
        isTrue,
        reason: firstSave.errorOrNull?.message,
      );

      final secondSave = await repository.save(
        firstSave.valueOrNull!.copyWith(name: 'Aria Updated'),
      );

      expect(
        secondSave.isOk,
        isTrue,
        reason: secondSave.errorOrNull?.message,
      );
      expect(await file.exists(), isTrue);
    } finally {
      if (await dir.exists()) {
        await dir.delete(recursive: true);
      }
    }
  });

  test('save deletes the previous portrait file when the new portraitKey is null',
      () async {
    final dir = await Directory.systemTemp.createTemp('questingr-test');
    try {
      final file = File('${dir.path}/portrait.png')
        ..writeAsBytesSync([1, 2, 3]);
      final character = _buildCharacter().copyWith(portraitKey: file.path);
      final firstSave = await repository.save(character);
      expect(
        firstSave.isOk,
        isTrue,
        reason: firstSave.errorOrNull?.message,
      );

      final secondSave = await repository.save(
        firstSave.valueOrNull!.copyWith(portraitKey: null),
      );

      expect(
        secondSave.isOk,
        isTrue,
        reason: secondSave.errorOrNull?.message,
      );
      expect(await file.exists(), isFalse);
      final getResult = await repository.getById(character.id);
      expect(getResult.valueOrNull!.portraitKey, isNull);
    } finally {
      if (await dir.exists()) {
        await dir.delete(recursive: true);
      }
    }
  });

  test('save still succeeds when the existing row is corrupt', () async {
    final character = _buildCharacter();
    await db.upsertCharacterRow(
      CharacterRow(
        id: character.id,
        name: character.name,
        level: character.level,
        classIndex: character.characterClass.index,
        data: '{not-json',
        createdAt: character.createdAt,
        updatedAt: character.updatedAt,
        version: character.version,
        syncStatus: character.syncStatus.name,
      ),
    );

    final saveResult = await repository.save(character);

    expect(
      saveResult.isOk,
      isTrue,
      reason: saveResult.errorOrNull?.message,
    );
  });
}

Character _buildCharacter() {
  final timestamp = DateTime.utc(2024, 1, 2, 3, 4, 5);
  return Character(
    id: 'character-1',
    name: 'Aria',
    portraitKey: 'portraits/aria.png',
    race: const SrdRef(category: 'races', index: 'elf', name: 'Elf'),
    subrace: const SrdRef(
      category: 'subraces',
      index: 'high-elf',
      name: 'High Elf',
    ),
    characterClass: const SrdRef(
      category: 'classes',
      index: 'wizard',
      name: 'Wizard',
    ),
    background: const SrdRef(
      category: 'backgrounds',
      index: 'sage',
      name: 'Sage',
    ),
    alignment: 'Neutral Good',
    level: 5,
    xp: 6500,
    abilityScores: const AbilityScores(
      strength: 8,
      dexterity: 14,
      constitution: 12,
      intelligence: 17,
      wisdom: 13,
      charisma: 10,
    ),
    inspiration: true,
    hitPoints: const HitPoints(max: 32, current: 25, temporary: 4),
    armorClass: 15,
    speed: 30,
    skills: const [
      SkillEntry(skillId: 'arcana', proficiency: Proficiency.expert),
      SkillEntry(
        skillId: 'investigation',
        proficiency: Proficiency.proficient,
      ),
      SkillEntry(skillId: 'athletics', proficiency: Proficiency.none),
    ],
    spellcasting: const Spellcasting(
      ability: 'int',
      slots: [
        SpellSlotTrack(level: 1, total: 4, used: 1),
        SpellSlotTrack(level: 2, total: 3),
        SpellSlotTrack(level: 3, total: 2, used: 2),
      ],
      knownSpells: ['mage-armor', 'magic-missile', 'shield'],
      preparedSpells: ['magic-missile', 'shield'],
    ),
    feats: const [
      SrdRef(category: 'feats', index: 'alert', name: 'Alert'),
    ],
    equipment: const [
      InventoryItem(
        id: 'item-1',
        ref: SrdRef(
          category: 'equipment',
          index: 'quarterstaff',
          name: 'Quarterstaff',
        ),
        equipped: true,
      ),
      InventoryItem(
        id: 'item-2',
        ref: SrdRef(
          category: 'equipment',
          index: 'spellbook',
          name: 'Spellbook',
        ),
      ),
    ],
    currency: const Currency(cp: 12, sp: 7, ep: 1, gp: 25, pp: 2),
    backstory: 'A scholar who left the tower to seek lost knowledge.',
    notes: 'Keeps a copy of every spell in the spellbook.',
    schemaVersion: 1,
    createdAt: timestamp,
    updatedAt: timestamp,
    version: 4,
    syncStatus: SyncStatus.clean,
  );
}
