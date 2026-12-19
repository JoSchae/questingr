import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:questingr/app.dart';
import 'package:questingr/core/di/providers.dart';
import 'package:questingr/core/error/result.dart';
import 'package:questingr/data/models/character.dart';
import 'package:questingr/data/models/srd_entry.dart';
import 'package:questingr/data/repositories/character_repository.dart';
import 'package:questingr/data/repositories/content_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FakeCharacterRepository implements CharacterRepository {
  const FakeCharacterRepository();

  @override
  Stream<List<Character>> watchAll() => Stream.value(const <Character>[]);

  @override
  Future<Result<Character>> getById(String id) async =>
      const Err<Character>(NotFoundError('none'));

  @override
  Future<Result<Character>> save(Character c) async => Ok(c);

  @override
  Future<Result<void>> delete(String id) async => const Ok(null);
}

class FakeContentRepository implements ContentRepository {
  const FakeContentRepository();

  @override
  Future<Result<List<SrdEntry>>> entries(String category) async =>
      const Ok<List<SrdEntry>>([]);

  @override
  Future<Result<List<SrdEntry>>> search(String query, String category) async =>
      const Ok<List<SrdEntry>>([]);

  @override
  Future<Result<int>> seedIfEmpty() async => const Ok<int>(0);
}

void main() {
  testWidgets('QuestingrApp shows the empty character state', (tester) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          characterRepositoryProvider.overrideWithValue(
            const FakeCharacterRepository(),
          ),
          contentRepositoryProvider.overrideWithValue(
            const FakeContentRepository(),
          ),
        ],
        child: const QuestingrApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('No characters yet'), findsOneWidget);
  });
}
