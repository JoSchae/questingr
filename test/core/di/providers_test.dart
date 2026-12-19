import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:material_ui/material_ui.dart' show ThemeMode;
import 'package:questingr/core/di/providers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('theme mode is persisted', () async {
    SharedPreferences.setMockInitialValues({'themeMode': 'dark'});
    final container = ProviderContainer();
    addTearDown(container.dispose);

    await container.read(sharedPreferencesProvider.future);

    expect(container.read(themeModeProvider), ThemeMode.dark);

    await container.read(themeModeProvider.notifier).set(ThemeMode.light);

    expect(container.read(themeModeProvider), ThemeMode.light);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('themeMode'), 'light');
  });

  test('theme mode rolls back when persistence fails', () async {
    final container = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWith(
          (ref) async => _ThrowingPrefs(),
        ),
      ],
    );
    addTearDown(container.dispose);

    await container.read(sharedPreferencesProvider.future);

    expect(container.read(themeModeProvider), ThemeMode.system);

    await container.read(themeModeProvider.notifier).set(ThemeMode.dark);

    expect(container.read(themeModeProvider), ThemeMode.system);
  });
}

class _ThrowingPrefs extends Fake implements SharedPreferences {
  @override
  String? getString(String key) => null;

  @override
  Future<bool> setString(String key, String value) {
    throw StateError('disk full');
  }
}
