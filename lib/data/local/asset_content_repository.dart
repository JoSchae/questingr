import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../../../core/constants/app_constants.dart';
import '../../../core/error/result.dart';
import '../models/srd_entry.dart';
import '../repositories/content_repository.dart';
import 'app_database.dart';

/// Serves the bundled SRD assets. On first run the assets are seeded into the
/// local DB so every later phase queries content through one path — and a
/// remote content table can replace this class without UI changes.
class AssetContentRepository implements ContentRepository {
  AssetContentRepository(this._db);

  final AppDatabase _db;
  Future<Result<int>>? _seedInFlight;

  @override
  Future<Result<int>> seedIfEmpty() {
    if (_seedInFlight != null) return _seedInFlight!;
    final f = _doSeed();
    _seedInFlight = f;
    f.whenComplete(() {
      _seedInFlight = null;
    });
    return f;
  }

  Future<Result<int>> _doSeed() async {
    try {
      final existing = await _db.srdEntryCount();
      if (existing > 0) return Ok(existing);
      final rows = <SrdEntryRow>[];
      for (final category in srdCategories) {
        final raw =
            await rootBundle.loadString('assets/content/srd/$category.json');
        final envelope = jsonDecode(raw) as Map<String, dynamic>;
        final entries =
            (envelope['entries'] as List).cast<Map<String, dynamic>>();
        for (final e in entries) {
          final rawIndex = e['index'] ??
              e['name']
                  .toString()
                  .toLowerCase()
                  .replaceAll(RegExp(r'[^a-z0-9]+'), '-');
          rows.add(SrdEntryRow(
            category: category,
            srdIndex: rawIndex as String,
            name: (e['name'] as String?) ?? (e['index'] as String),
            payload: jsonEncode(e),
            srdVersion: envelope['srdVersion'] as String? ?? srdVersion,
          ));
        }
      }
      await _db.insertSrdRows(rows);
      return Ok(rows.length);
    } catch (e) {
      return Err(StorageError('Failed to seed SRD content: $e'));
    }
  }

  Future<Result<int>> _seedIfTableEmpty() async {
    if (await _db.srdEntryCount() > 0) return const Ok(0);
    return seedIfEmpty();
  }

  SrdEntry _fromRow(SrdEntryRow row) => SrdEntry(
        category: row.category,
        srdIndex: row.srdIndex,
        name: row.name,
        payload: jsonDecode(row.payload) as Map<String, dynamic>,
        srdVersion: row.srdVersion,
      );

  @override
  Future<Result<List<SrdEntry>>> entries(String category) async {
    try {
      final seed = await _seedIfTableEmpty();
      final seedErr = seed.errorOrNull;
      if (seedErr != null) return Err(seedErr);
      final rows = await _db.srdByCategory(category);
      return Ok(rows.map(_fromRow).toList());
    } catch (e) {
      return Err(StorageError('Failed to load "$category": $e'));
    }
  }

  @override
  Future<Result<List<SrdEntry>>> search(String query, String category) async {
    try {
      final seed = await _seedIfTableEmpty();
      final seedErr = seed.errorOrNull;
      if (seedErr != null) return Err(seedErr);
      final rows = await _db.searchSrd(query, category);
      return Ok(rows.map(_fromRow).toList());
    } catch (e) {
      return Err(StorageError('Search failed: $e'));
    }
  }
}
