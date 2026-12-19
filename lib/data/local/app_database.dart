import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

/// One row per character. [data] holds the full serialized domain model as
/// JSON; the scalar columns exist for querying/ordering. This keeps one
/// source of truth (the freezed model) while staying SQL-queryable — and the
/// same JSON becomes the REST payload when the remote phase arrives.
@DataClassName('CharacterRow')
class CharacterRows extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  IntColumn get level => integer()();
  TextColumn get classIndex => text().named('class_index')();
  TextColumn get data => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  IntColumn get version => integer()();
  TextColumn get syncStatus => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('InventoryItemRow')
class InventoryItemRows extends Table {
  TextColumn get id => text()();
  TextColumn get characterId => text().references(CharacterRows, #id)();
  TextColumn get data => text()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('SrdEntryRow')
class SrdEntryRows extends Table {
  TextColumn get category => text()();
  TextColumn get srdIndex => text().named('srd_index')();
  TextColumn get name => text()();
  TextColumn get payload => text()();
  TextColumn get srdVersion => text().named('srd_version')();

  @override
  Set<Column> get primaryKey => {category, srdIndex};
}

@DriftDatabase(tables: [CharacterRows, InventoryItemRows, SrdEntryRows])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  /// For tests: any drift [QueryExecutor] works, e.g. NativeDatabase.memory().
  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON;');
    },
  );

  // --- characters ---
  Future<List<CharacterRow>> allCharacterRows() => (select(characterRows)
            ..orderBy([(c) => OrderingTerm.desc(c.updatedAt)]))
        .get();

  Stream<List<CharacterRow>> watchCharacterRows() => (select(characterRows)
            ..orderBy([(c) => OrderingTerm.desc(c.updatedAt)]))
        .watch();

  Future<CharacterRow?> characterRowById(String id) =>
      (select(characterRows)..where((c) => c.id.equals(id)))
          .getSingleOrNull();

  Future<void> upsertCharacterRow(CharacterRow row) =>
      into(characterRows).insertOnConflictUpdate(row);

  Future<void> deleteCharacterRow(String id) =>
      (delete(characterRows)..where((c) => c.id.equals(id))).go();

  // --- inventory ---
  Future<List<InventoryItemRow>> inventoryOf(String characterId) =>
      (select(inventoryItemRows)
            ..where((i) => i.characterId.equals(characterId)))
          .get();

  Future<void> upsertInventoryRow(InventoryItemRow row) =>
      into(inventoryItemRows).insertOnConflictUpdate(row);

  Future<void> deleteInventoryOf(String characterId) =>
      (delete(inventoryItemRows)
            ..where((i) => i.characterId.equals(characterId)))
          .go();

  // --- srd content ---
  Future<int> srdEntryCount() async =>
      ((await customSelect('SELECT COUNT(*) AS c FROM srd_entry_rows')
              .getSingle())
          .data['c'] as num)
          .toInt();

  Future<void> insertSrdRows(List<SrdEntryRow> rows) async =>
      await batch((b) => b.insertAll(srdEntryRows, rows));

  Future<List<SrdEntryRow>> srdByCategory(String category) =>
      (select(srdEntryRows)
            ..where((e) => e.category.equals(category))
            ..orderBy([(e) => OrderingTerm.asc(e.name)]))
          .get();

  Future<List<SrdEntryRow>> searchSrd(String query, String category) {
    final escaped = query
        .replaceAll('\\', '\\\\')
        .replaceAll('%', '\\%')
        .replaceAll('_', '\\_');
    return (select(srdEntryRows)
          ..where(
            (e) =>
                e.name.like('%$escaped%', escapeChar: '\\') &
                e.category.equals(category),
          )
          ..orderBy([(e) => OrderingTerm.asc(e.name)]))
        .get();
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/questingr.sqlite');
    return NativeDatabase.createInBackground(file);
  });
}
