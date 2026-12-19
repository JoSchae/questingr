import 'dart:convert';
import 'dart:io' show File;

import 'package:flutter/foundation.dart' show debugPrint;

import '../../core/error/result.dart';
import '../models/character.dart';
import '../repositories/character_repository.dart';
import 'app_database.dart';

/// drift/sqflite implementation of [CharacterRepository] — the only
/// storage-specific code in Phase 1.
class LocalCharacterRepository implements CharacterRepository {
  LocalCharacterRepository(this._db);

  final AppDatabase _db;

  Character _fromRow(CharacterRow row) =>
      Character.fromJson(jsonDecode(row.data) as Map<String, dynamic>);

  CharacterRow _toRow(Character c) => CharacterRow(
        id: c.id,
        name: c.name,
        level: c.level,
        classIndex: c.characterClass.index,
        data: jsonEncode(c.toJson()),
        createdAt: c.createdAt,
        updatedAt: c.updatedAt,
        version: c.version,
        syncStatus: c.syncStatus.name,
      );

  @override
  Stream<List<Character>> watchAll() =>
      _db.watchCharacterRows().map((rows) {
        final characters = <Character>[];
        var skipped = 0;
        for (final row in rows) {
          try {
            characters.add(_fromRow(row));
          } catch (_) {
            skipped++;
          }
        }
        if (skipped > 0) {
          debugPrint(
              'questingr: skipped $skipped unreadable character row(s)');
        }
        return characters;
      });

  @override
  Future<Result<Character>> getById(String id) async {
    try {
      final row = await _db.characterRowById(id);
      if (row == null) return Err(NotFoundError('Character "$id" not found'));
      return Ok(_fromRow(row));
    } catch (e) {
      return Err(StorageError('Failed to load character: $e'));
    }
  }

  @override
  Future<Result<Character>> save(Character character) async {
    try {
      final saved = character.touch();
      String? previousPortraitKey;
      try {
        final row = await _db.characterRowById(saved.id);
        if (row != null) {
          final decoded = jsonDecode(row.data);
          if (decoded is Map<String, dynamic>) {
            previousPortraitKey = decoded['portraitKey'] as String?;
          }
        }
      } catch (_) {
        // unreadable existing row: proceed with the save, skip file cleanup
      }
      await _db.transaction(() async {
        await _db.upsertCharacterRow(_toRow(saved));
        await _db.deleteInventoryOf(saved.id);
        for (final item in saved.equipment) {
          await _db.upsertInventoryRow(InventoryItemRow(
            id: item.id,
            characterId: saved.id,
            data: jsonEncode(item.toJson()),
            updatedAt: saved.updatedAt,
          ));
        }
      });
      if (previousPortraitKey != null &&
          previousPortraitKey != saved.portraitKey) {
        try {
          final old = File(previousPortraitKey);
          if (await old.exists()) await old.delete();
        } catch (e) {
          debugPrint(
              'questingr: failed to delete superseded portrait file: $e');
        }
      }
      return Ok(saved);
    } catch (e) {
      return Err(StorageError('Failed to save character: $e'));
    }
  }

  @override
  Future<Result<void>> delete(String id) async {
    try {
      String? portraitKey;
      try {
        final row = await _db.characterRowById(id);
        if (row != null) {
          final decoded = jsonDecode(row.data);
          if (decoded is Map<String, dynamic>) {
            portraitKey = decoded['portraitKey'] as String?;
          }
        }
      } catch (_) {
        // unreadable row: proceed with the DB delete, skip file cleanup
      }
      await _db.transaction(() async {
        await _db.deleteInventoryOf(id);
        await _db.deleteCharacterRow(id);
      });
      if (portraitKey != null) {
        try {
          final file = File(portraitKey);
          if (await file.exists()) await file.delete();
        } catch (e) {
          debugPrint('questingr: failed to delete portrait file: $e');
        }
      }
      return const Ok(null);
    } catch (e) {
      return Err(StorageError('Failed to delete character: $e'));
    }
  }
}
