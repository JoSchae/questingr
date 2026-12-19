import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:questingr/data/local/app_database.dart';
import 'package:questingr/data/local/asset_content_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late AppDatabase db;
  late AssetContentRepository repository;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repository = AssetContentRepository(db);
  });

  tearDown(() async {
    await db.close();
  });

  test('pre-filled entries and search return rows without reseeding',
      () async {
    await db.insertSrdRows([
      const SrdEntryRow(
        category: 'spells',
        srdIndex: 'fireball',
        name: 'Fireball',
        payload: '{"name":"Fireball"}',
        srdVersion: 'test',
      ),
      const SrdEntryRow(
        category: 'equipment',
        srdIndex: 'fire-staff',
        name: 'Fire staff',
        payload: '{"name":"Fire staff"}',
        srdVersion: 'test',
      ),
    ]);

    final entries = await repository.entries('spells');
    expect(entries.isOk, isTrue);
    expect(entries.valueOrNull, hasLength(1));
    expect(entries.valueOrNull!.single.name, 'Fireball');

    final search = await repository.search('fire', 'spells');
    expect(search.isOk, isTrue);
    expect(search.valueOrNull, hasLength(1));
    expect(search.valueOrNull!.single.name, 'Fireball');
    expect(await db.srdEntryCount(), 2);
  });

  test('entries seeds an empty table and repeated seeding is idempotent',
      () async {
    final result = await repository.entries('races');

    expect(
      result.isErr || result.valueOrNull!.isNotEmpty,
      isTrue,
      reason: 'empty table must trigger seedIfEmpty, never Ok([])',
    );
    expect(result.isOk, isTrue);
    expect(result.valueOrNull, isNotEmpty);

    final seededCount = await db.srdEntryCount();
    expect(seededCount, greaterThan(0));

    final secondSeed = await repository.seedIfEmpty();
    expect(secondSeed.isOk, isTrue);
    expect(await db.srdEntryCount(), seededCount);
  });

  test('search seeds an empty table', () async {
    final result = await repository.search('fire', 'spells');

    expect(
      result.isErr || result.valueOrNull!.isNotEmpty,
      isTrue,
      reason: 'empty table must trigger seedIfEmpty, never Ok([])',
    );
    expect(result.isOk, isTrue);
    expect(result.valueOrNull, isNotEmpty);
    expect(await db.srdEntryCount(), greaterThan(0));
  });

  test('concurrent seedIfEmpty calls share one seed attempt', () async {
    final results = await Future.wait([
      repository.seedIfEmpty(),
      repository.seedIfEmpty(),
    ]);

    expect(results[0].isOk, isTrue);
    expect(results[1].isOk, isTrue);
    expect(results[0].valueOrNull, greaterThan(0));
    expect(results[1].valueOrNull, results[0].valueOrNull);
    expect(await db.srdEntryCount(), results[0].valueOrNull);
  });
}
