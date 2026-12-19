import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/character_creation/presentation/character_creation_screen.dart';
import '../../features/character_list/presentation/character_list_screen.dart';
import '../../features/character_sheet/presentation/character_sheet_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';

/// Declarative routing — deep-link/web-ready for later phases.
final goRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'characters',
        builder: (context, state) => const CharacterListScreen(),
      ),
      GoRoute(
        path: '/characters/new',
        name: 'character-create',
        builder: (context, state) => const CharacterCreationScreen(),
      ),
      GoRoute(
        path: '/characters/:id',
        name: 'character-sheet',
        builder: (context, state) =>
            CharacterSheetScreen(id: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/characters/:id/edit',
        name: 'character-edit',
        builder: (context, state) => CharacterCreationScreen(
              editCharacterId: state.pathParameters['id']!,
            ),
      ),
      GoRoute(
        path: '/settings',
        name: 'settings',
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
});
