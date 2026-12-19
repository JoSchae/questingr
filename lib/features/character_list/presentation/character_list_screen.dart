import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/providers.dart';
import '../../../../data/models/character.dart';

/// Home screen: the character list. Reads straight from the repository
/// interface stream — storage-agnostic by construction.
class CharacterListScreen extends ConsumerStatefulWidget {
  const CharacterListScreen({super.key});

  @override
  ConsumerState<CharacterListScreen> createState() => _CharacterListScreenState();
}

class _CharacterListScreenState extends ConsumerState<CharacterListScreen> {
  late final Stream<List<Character>> _stream;

  @override
  void initState() {
    super.initState();
    _stream = ref.read(characterRepositoryProvider).watchAll();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('questingr'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => context.push('/settings'),
          ),
        ],
      ),
      body: StreamBuilder<List<Character>>(
        stream: _stream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting &&
              !snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Failed to load characters: ${snapshot.error}'));
          }
          final characters = snapshot.data ?? const [];
          if (characters.isEmpty) return const _EmptyState();
          return ListView.builder(
            itemCount: characters.length,
            itemBuilder: (context, i) => _CharacterTile(character: characters[i]),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/characters/new'),
        icon: const Icon(Icons.add),
        label: const Text('New character'),
      ),
    );
  }
}

class _CharacterTile extends StatelessWidget {
  const _CharacterTile({required this.character});
  final Character character;

  @override
  Widget build(BuildContext context) {
    final subtitle = [
      if (character.race != null) character.race!.name,
      character.characterClass.name,
      'level ${character.level}',
    ].join(' · ');
    return ListTile(
      leading: CircleAvatar(
        child: Text(character.name.isNotEmpty
            ? character.name[0].toUpperCase()
            : '?'),
      ),
      title: Text(character.name),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => context.push('/characters/${character.id}'),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.person_add_alt_1_outlined,
              size: 64, color: Theme.of(context).colorScheme.primary),
          const SizedBox(height: 12),
          Text('No characters yet', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 4),
          const Text('Tap "New character" to create your first hero.'),
        ],
      ),
    );
  }
}
