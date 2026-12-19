import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:questingr/data/local/app_database.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  test('foreign keys are enabled and tables are created', () async {
    await db.srdEntryCount();

    final pragmaRow = await db.customSelect('PRAGMA foreign_keys;').getSingle();
    expect(pragmaRow.data['foreign_keys'], 1);

    final tableRow = await db.customSelect(
      'SELECT name FROM sqlite_master '
      'WHERE type=\'table\' AND name=\'character_rows\';',
    ).getSingleOrNull();
    expect(tableRow, isNotNull);
  });

  test('searchSrd filters name matches by category', () async {
    await db.insertSrdRows([
      const SrdEntryRow(
        category: 'spells',
        srdIndex: 'fireball',
        name: 'fireball',
        payload: '{}',
        srdVersion: 'test',
      ),
      const SrdEntryRow(
        category: 'equipment',
        srdIndex: 'fire-staff',
        name: 'fire staff',
        payload: '{}',
        srdVersion: 'test',
      ),
    ]);

    final spells = await db.searchSrd('fire', 'spells');
    expect(spells, hasLength(1));
    expect(spells.single.srdIndex, 'fireball');
    expect(spells.single.category, 'spells');

    final equipment = await db.searchSrd('fire', 'equipment');
    expect(equipment, hasLength(1));
    expect(equipment.single.srdIndex, 'fire-staff');
    expect(equipment.single.category, 'equipment');

    expect(await db.searchSrd('fire', 'races'), isEmpty);
  });

  test('searchSrd treats SQL LIKE wildcards as literal characters', () async {
    await db.insertSrdRows([
      const SrdEntryRow(
        category: 'equipment',
        srdIndex: 'hundred-percent-rope',
        name: '100% rope',
        payload: '{}',
        srdVersion: 'test',
      ),
      const SrdEntryRow(
        category: 'equipment',
        srdIndex: 'a-b',
        name: 'a_b',
        payload: '{}',
        srdVersion: 'test',
      ),
      const SrdEntryRow(
        category: 'equipment',
        srdIndex: 'axe',
        name: 'axe',
        payload: '{}',
        srdVersion: 'test',
      ),
    ]);

    final percentMatches = await db.searchSrd('%', 'equipment');
    expect(percentMatches.map((row) => row.name).toList(), ['100% rope']);

    final underscoreMatches = await db.searchSrd('_', 'equipment');
    expect(underscoreMatches.map((row) => row.name).toList(), ['a_b']);

    final numericMatches = await db.searchSrd('100', 'equipment');
    expect(numericMatches, hasLength(1));
    expect(numericMatches.single.name, '100% rope');
  });

  test('searchSrd orders name matches ascending', () async {
    await db.insertSrdRows([
      const SrdEntryRow(
        category: 'equipment',
        srdIndex: 'b-sword',
        name: 'b-sword',
        payload: '{}',
        srdVersion: 'test',
      ),
      const SrdEntryRow(
        category: 'equipment',
        srdIndex: 'a-sword',
        name: 'a-sword',
        payload: '{}',
        srdVersion: 'test',
      ),
    ]);

    final matches = await db.searchSrd('sword', 'equipment');

    expect(matches.map((row) => row.name).toList(), ['a-sword', 'b-sword']);
  });

  test('srdEntryCount returns 0 on an empty database', () async {
    expect(await db.srdEntryCount(), 0);
  });

  test('srdEntryCount counts all inserted rows across categories', () async {
    await db.insertSrdRows([
      const SrdEntryRow(
        category: 'spells',
        srdIndex: 'fireball',
        name: 'fireball',
        payload: '{}',
        srdVersion: 'test',
      ),
      const SrdEntryRow(
        category: 'equipment',
        srdIndex: 'rope',
        name: 'rope',
        payload: '{}',
        srdVersion: 'test',
      ),
      SrdEntryRow(
        category: 'spells',
        srdIndex: 'large-payload',
        name: 'large payload',
        payload: List.filled(100000, 'x').join(),
        srdVersion: 'test',
      ),
    ]);

    expect(await db.srdEntryCount(), 3);
  });
}
