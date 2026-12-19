import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/di/providers.dart';
import '../../../../core/error/result.dart';
import '../../../../data/models/character.dart';
import '../../../../data/models/skill_entry.dart';

part 'character_sheet_screen.g.dart';

@riverpod
class CharacterSheetController extends _$CharacterSheetController {
  late final String _id;

  @override
  Future<Character> build(String id) async {
    _id = id;
    final r = await ref.watch(characterRepositoryProvider).getById(id);
    return r.fold((c) => c, (e) => Future.error(e.message));
  }

  Future<Result<void>> delete() =>
      ref.read(characterRepositoryProvider).delete(_id);
}

/// Read-mostly character sheet with edit/delete actions.
class CharacterSheetScreen extends ConsumerWidget {
  const CharacterSheetScreen({super.key, required this.id});
  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncChar = ref.watch(characterSheetControllerProvider(id));
    return Scaffold(
      appBar: AppBar(
        title: Text(asyncChar.maybeWhen(data: (c) => c, orElse: () => null)?.name ?? 'Character'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: asyncChar.maybeWhen(data: (c) => c, orElse: () => null) == null
                ? null
                : () => context.push('/characters/$id/edit'),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: asyncChar.maybeWhen(data: (c) => c, orElse: () => null) == null
                ? null
                : () => _confirmDelete(context, ref),
          ),
        ],
      ),
      body: asyncChar.when(
        data: (c) => _SheetBody(character: c),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Failed to load character: $e')),
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete character?'),
        content: const Text('This cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;
    final result =
        await ref.read(characterSheetControllerProvider(id).notifier).delete();
    if (!context.mounted) return;
    result.fold(
      (_) => context.go('/'),
      (err) => ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(err.message)),
      ),
    );
  }
}

class _SheetBody extends StatelessWidget {
  const _SheetBody({required this.character});
  final Character character;

  @override
  Widget build(BuildContext context) {
    final c = character;
    final initial = c.name.isNotEmpty ? c.name[0].toUpperCase() : '?';
    final a = c.abilityScores;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(children: [
          CircleAvatar(
            radius: 32,
            child: c.portraitKey != null
                ? ClipOval(
                    child: Image.file(
                      File(c.portraitKey!),
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Text(
                        initial,
                        style: const TextStyle(fontSize: 28),
                      ),
                    ),
                  )
                : Text(
                    initial,
                    style: const TextStyle(fontSize: 28),
                  ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(c.name,
                    style: Theme.of(context).textTheme.headlineSmall),
                Text([
                  if (c.race != null) c.race!.name,
                  if (c.subrace != null) c.subrace!.name,
                  c.characterClass.name,
                  'level ${c.level}',
                ].join(' · ')),
                if (c.alignment != null) Text(c.alignment!),
              ],
            ),
          ),
        ]),
        const SizedBox(height: 16),
        _section(context, 'Combat', [
          _stat(context, 'HP', '${c.hitPoints.current}/${c.hitPoints.max}'
              '${c.hitPoints.temporary > 0 ? ' (+${c.hitPoints.temporary} temp)' : ''}'),
          _stat(context, 'AC', '${c.armorClass}'),
          _stat(context, 'Speed', '${c.speed} ft'),
          _stat(context, 'Prof. bonus', '+${c.proficiencyBonus}'),
          _stat(context, 'Inspiration', c.inspiration ? 'yes' : 'no'),
        ]),
        _section(context, 'Ability scores', [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _abilityChip(context, 'STR', a.strength, a.strengthModifier),
              _abilityChip(context, 'DEX', a.dexterity, a.dexterityModifier),
              _abilityChip(context, 'CON', a.constitution, a.constitutionModifier),
              _abilityChip(context, 'INT', a.intelligence, a.intelligenceModifier),
              _abilityChip(context, 'WIS', a.wisdom, a.wisdomModifier),
              _abilityChip(context, 'CHA', a.charisma, a.charismaModifier),
            ],
          ),
        ]),
        _section(context, 'Skills', [
          if (c.skills.isEmpty)
            const Text('—')
          else
            Wrap(
              spacing: 6,
              children: [
                for (final s in c.skills)
                  Chip(
                    label: Text(
                        '${s.skillId}${s.proficiency == Proficiency.expert ? ' (expertise)' : ''}'),
                  ),
              ],
            ),
        ]),
        if (c.spellcasting != null)
          _section(context, 'Spellcasting', [
            Text('Ability: ${c.spellcasting!.ability.toUpperCase()}'),
            for (final slot in c.spellcasting!.slots)
              Text('Level ${slot.level} slots: ${slot.remaining}/${slot.total}'),
            if (c.spellcasting!.knownSpells.isNotEmpty)
              Wrap(
                spacing: 6,
                children: [
                  for (final id in c.spellcasting!.knownSpells)
                    Chip(label: Text(id)),
                ],
              ),
          ]),
        _section(context, 'Equipment', [
          if (c.equipment.isEmpty)
            const Text('—')
          else
            ...c.equipment.map((i) => ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(i.equipped
                      ? Icons.check_box
                      : Icons.inventory_2_outlined),
                  title: Text(i.ref.name),
                  subtitle: Text('x${i.quantity}'),
                )),
          Text(
              'Currency: ${c.currency.gp} gp, ${c.currency.sp} sp, ${c.currency.cp} cp, ${c.currency.ep} ep, ${c.currency.pp} pp'),
        ]),
        if (c.backstory.isNotEmpty)
          _section(context, 'Backstory', [Text(c.backstory)]),
        if (c.notes.isNotEmpty) _section(context, 'Notes', [Text(c.notes)]),
      ],
    );
  }

  static Widget _section(
      BuildContext context, String title, List<Widget> children) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          const Divider(),
          ...children,
        ],
      ),
    );
  }

  static Widget _stat(BuildContext context, String k, String v) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Row(children: [
          SizedBox(
              width: 110,
              child:
                  Text(k, style: const TextStyle(fontWeight: FontWeight.w600))),
          Text(v),
        ]),
      );

  static Widget _abilityChip(
          BuildContext context, String label, int score, int mod) =>
      Chip(
        label: Text('$label $score (${mod >= 0 ? '+' : ''}$mod)'),
      );
}
