import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/local/app_database.dart';
import '../../data/local/asset_content_repository.dart';
import '../../data/local/local_character_repository.dart';
import '../../data/repositories/character_repository.dart';
import '../../data/repositories/content_repository.dart';

/// The single place where concrete implementations are bound to interfaces.
/// Phase 7 (remote DB + sync) swaps [LocalCharacterRepository] for a
/// syncing implementation right here — no widget or notifier changes.
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final characterRepositoryProvider = Provider<CharacterRepository>(
  (ref) => LocalCharacterRepository(ref.watch(appDatabaseProvider)),
);

final contentRepositoryProvider = Provider<ContentRepository>(
  (ref) => AssetContentRepository(ref.watch(appDatabaseProvider)),
);

final sharedPreferencesProvider = FutureProvider<SharedPreferences>(
  (ref) => SharedPreferences.getInstance(),
);

/// Theme mode — settings only, so it lives in shared_preferences (entities
/// never go there).
final themeModeProvider = NotifierProvider<ThemeModeNotifier, ThemeMode>(
  ThemeModeNotifier.new,
);

class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() {
    final prefs = ref
        .watch(sharedPreferencesProvider)
        .maybeWhen(data: (p) => p, orElse: () => null);
    return switch (prefs?.getString('themeMode')) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  Future<void> set(ThemeMode mode) async {
    final previous = state;
    state = mode;
    try {
      final prefs = await ref.read(sharedPreferencesProvider.future);
      await prefs.setString('themeMode', mode.name);
    } catch (e) {
      state = previous;
      debugPrint('questingr: failed to persist theme mode: $e');
    }
  }
}
