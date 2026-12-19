import 'dart:io';

import 'package:collection/collection.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/di/content_providers.dart';
import '../../../../core/di/providers.dart';
import '../../../../core/error/result.dart';
import '../../../../core/utils/ability.dart';
import '../../../../core/utils/id.dart';
import '../../../../data/models/ability_scores.dart';
import '../../../../data/models/character.dart';
import '../../../../data/models/currency.dart';
import '../../../../data/models/hit_points.dart';
import '../../../../data/models/inventory_item.dart';
import '../../../../data/models/skill_entry.dart';
import '../../../../data/models/srd_entry.dart';
import '../../../../data/models/srd_ref.dart';
import '../../../../data/models/spellcasting.dart';
import 'character_creation_controller.dart';

/// Multi-step character creation flow:
/// basics → race → class → abilities → skills → equipment → spells (casters)
/// → review.
class CharacterCreationScreen extends ConsumerStatefulWidget {
  const CharacterCreationScreen({super.key, this.editCharacterId});
  final String? editCharacterId;

  @override
  ConsumerState<CharacterCreationScreen> createState() =>
      _CharacterCreationScreenState();
}

class _CharacterCreationScreenState
    extends ConsumerState<CharacterCreationScreen> {
  final PageController _pageController = PageController();
  int _step = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final notifier = ref.read(creationDraftProvider.notifier);
      if (widget.editCharacterId != null) {
        final ok = await notifier.startEdit(widget.editCharacterId!);
        if (!ok && mounted) context.go('/');
      } else {
        notifier.startNew();
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  bool get _isCaster =>
      ref.watch(creationDraftProvider).draft?.spellcasting != null;

  int get _stepCount => _isCaster ? 8 : 7;

  void _update(Character Function(Character c) f) =>
      ref.read(creationDraftProvider.notifier).update(f);

  List<Widget> _steps(Character draft) => [
        _BasicsStep(draft: draft, onChanged: _update),
        _RaceStep(draft: draft, onChanged: _update),
        _ClassStep(draft: draft, onChanged: _update),
        _AbilitiesStep(draft: draft, onChanged: _update),
        _SkillsStep(draft: draft, onChanged: _update),
        _EquipmentStep(draft: draft, onChanged: _update),
        if (_isCaster) _SpellsStep(draft: draft, onChanged: _update),
        _ReviewStep(draft: draft),
      ];

  void _goTo(int step) {
    _pageController.animateToPage(
      step,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
    );
    setState(() => _step = step);
  }

  void _next() {
    if (_step < _stepCount - 1) {
      _goTo(_step + 1);
    } else {
      _save();
    }
  }

  void _back() {
    if (_step > 0) {
      _goTo(_step - 1);
    } else {
      context.pop();
    }
  }

  Future<void> _save() async {
    final result = await ref.read(creationDraftProvider.notifier).save();
    if (!mounted) return;
    result.fold(
      (c) => context.go('/characters/${c.id}'),
      (e) => ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(e.message)),
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final draft = ref.watch(creationDraftProvider).draft;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.editCharacterId == null
            ? 'New character'
            : 'Edit character'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: LinearProgressIndicator(value: (_step + 1) / _stepCount),
        ),
      ),
      body: draft == null
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Expanded(
                  child: PageView(
                    controller: _pageController,
                    physics: const NeverScrollableScrollPhysics(),
                    children: _steps(draft),
                  ),
                ),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        TextButton(
                          onPressed: _back,
                          child: const Text('Back'),
                        ),
                        const Spacer(),
                        Text('Step ${_step + 1} of $_stepCount'),
                        const SizedBox(width: 12),
                        FilledButton(
                          onPressed: _next,
                          child: Text(_step == _stepCount - 1 ? 'Save' : 'Next'),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

// ---------------------------------------------------------------- steps ---

class _BasicsStep extends ConsumerWidget {
  const _BasicsStep({required this.draft, required this.onChanged});
  final Character draft;
  final void Function(Character Function(Character)) onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final alignments = ref.watch(srdEntriesProvider('alignments'));
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Basics', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 16),
        TextFormField(
          initialValue: draft.name,
          decoration: const InputDecoration(
            labelText: 'Name *',
            border: OutlineInputBorder(),
          ),
          onChanged: (v) => onChanged((c) => c.copyWith(name: v)),
        ),
        const SizedBox(height: 16),
        alignments.when(
          data: (list) => DropdownButtonFormField<String>(
            initialValue: draft.alignment,
            decoration: const InputDecoration(
              labelText: 'Alignment',
              border: OutlineInputBorder(),
            ),
            items: [
              for (final a in list)
                DropdownMenuItem(value: a.name, child: Text(a.name)),
            ],
            onChanged: (v) => onChanged((c) => c.copyWith(alignment: v)),
          ),
          loading: () => const LinearProgressIndicator(),
          error: (e, _) => Text('Failed to load alignments: $e'),
        ),
        const SizedBox(height: 16),
        OutlinedButton.icon(
          icon: const Icon(Icons.photo_outlined),
          label: Text(draft.portraitKey == null
              ? 'Add portrait'
              : 'Change portrait'),
          onPressed: () async {
            try {
              final picked =
                  await ImagePicker().pickImage(source: ImageSource.gallery);
              if (picked == null) return;
              final docs = await getApplicationDocumentsDirectory();
              final portraitsDir = Directory('${docs.path}/portraits')
                ..createSync(recursive: true);
              final fileName = picked.name.split(RegExp(r'[/\\]')).last;
              final dest = await File(picked.path).copy(
                  '${portraitsDir.path}/${newId()}-$fileName');
              onChanged((c) => c.copyWith(portraitKey: dest.path));
            } catch (e) {
              if (!context.mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Could not save portrait: $e')),
              );
            }
          },
        ),
        if (draft.portraitKey != null) ...[
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.file(
              File(draft.portraitKey!),
              height: 120,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.broken_image),
            ),
          ),
        ],
      ],
    );
  }
}

class _RaceStep extends ConsumerWidget {
  const _RaceStep({required this.draft, required this.onChanged});
  final Character draft;
  final void Function(Character Function(Character)) onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final races = ref.watch(srdEntriesProvider('races'));
    final subraces = ref.watch(srdEntriesProvider('subraces'));
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Race', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 8),
        races.when(
          data: (list) => RadioGroup<String>(
            groupValue: draft.race?.index ?? '',
            onChanged: (v) {
              final r = list.firstWhereOrNull((e) => e.srdIndex == v);
              if (r == null) return;
              onChanged(
                (c) => c.copyWith(
                  race: SrdRef(
                      category: 'races', index: r.srdIndex, name: r.name),
                  subrace: null,
                ),
              );
            },
            child: Column(
              children: [
                for (final r in list)
                  RadioListTile<String>(
                      value: r.srdIndex, title: Text(r.name)),
              ],
            ),
          ),
          loading: () => const LinearProgressIndicator(),
          error: (e, _) => Text('Failed to load races: $e'),
        ),
        if (draft.race != null) ...[
          const SizedBox(height: 8),
          subraces.when(
            data: (list) {
              final options = list
                  .where((s) =>
                      (s.payload['race'] as Map?)?['index'] ==
                      draft.race!.index)
                  .toList();
              if (options.isEmpty) return const SizedBox.shrink();
              return DropdownButtonFormField<String>(
                initialValue: draft.subrace?.index,
                decoration: const InputDecoration(
                  labelText: 'Subrace',
                  border: OutlineInputBorder(),
                ),
                items: [
                  for (final s in options)
                    DropdownMenuItem(value: s.srdIndex, child: Text(s.name)),
                ],
                onChanged: (v) => onChanged(
                  (c) => c.copyWith(
                    subrace: v == null
                        ? null
                        : SrdRef(
                            category: 'subraces',
                            index: v,
                            name: options.firstWhereOrNull((o) => o.srdIndex == v)?.name ?? v),
                  ),
                ),
              );
            },
            loading: () => const LinearProgressIndicator(),
            error: (e, _) => Text('Failed to load subraces: $e'),
          ),
        ],
      ],
    );
  }
}

Set<String>? _allowedSkillIds(SrdEntry? cl) {
  if (cl == null) return const <String>{};
  try {
    final choices = cl.payload['proficiency_choices'] as List?;
    final profChoice = choices
        ?.where((p) => (p as Map)['type'] == 'proficiencies')
        .cast<Map>()
        .firstOrNull;
    if (profChoice == null) return null;
    final options =
        ((profChoice['from'] as Map)['options'] as List).cast<Map>();
    return {
      for (final o in options)
        ((o['item'] as Map)['index'] as String).replaceFirst('skill-', ''),
    };
  } catch (_) {
    return const <String>{};
  }
}

class _ClassStep extends ConsumerWidget {
  const _ClassStep({required this.draft, required this.onChanged});
  final Character draft;
  final void Function(Character Function(Character)) onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final classes = ref.watch(srdEntriesProvider('classes'));
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Class', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 8),
        classes.when(
          data: (list) => RadioGroup<String>(
            groupValue: draft.characterClass.index,
            onChanged: (v) {
              final cl = list.firstWhereOrNull((e) => e.srdIndex == v);
              final allowed = _allowedSkillIds(cl);
              if (cl == null) {
                onChanged((c) => c.copyWith(skills: const <SkillEntry>[]));
                return;
              }
              final hitDie = (cl.payload['hit_die'] as num?)?.toInt() ?? 6;
              final sc = cl.payload['spellcasting'] as Map?;
              final ability =
                  ((sc?['spellcasting_ability'] as Map?)?['index'] as String?) ??
                      'int';
              onChanged((c) => c.copyWith(
                    characterClass: SrdRef(
                        category: 'classes',
                        index: cl.srdIndex,
                        name: cl.name),
                    hitPoints: HitPoints(
                        max: hitDie + c.abilityScores.constitutionModifier,
                        current: hitDie + c.abilityScores.constitutionModifier),
                    spellcasting: sc == null
                        ? null
                        : Spellcasting(
                            ability: ability,
                            slots: const [
                              SpellSlotTrack(level: 1, total: 2),
                            ],
                          ),
                    skills: allowed == null
                        ? c.skills
                        : c.skills
                            .where((s) => allowed.contains(s.skillId))
                            .toList(),
                  ));
            },
            child: Column(
              children: [
                for (final cl in list)
                  RadioListTile<String>(
                    value: cl.srdIndex,
                    title: Text(cl.name),
                    subtitle: Text('Hit die: d${cl.payload['hit_die']}'),
                  ),
              ],
            ),
          ),
          loading: () => const LinearProgressIndicator(),
          error: (e, _) => Text('Failed to load classes: $e'),
        ),
      ],
    );
  }
}

class _AbilitiesStep extends ConsumerWidget {
  const _AbilitiesStep({required this.draft, required this.onChanged});
  final Character draft;
  final void Function(Character Function(Character)) onChanged;

  static const _labels = {
    'str': 'Strength',
    'dex': 'Dexterity',
    'con': 'Constitution',
    'int': 'Intelligence',
    'wis': 'Wisdom',
    'cha': 'Charisma',
  };

  int _scoreOf(AbilityScores a, String ability) => switch (ability) {
        'str' => a.strength,
        'dex' => a.dexterity,
        'con' => a.constitution,
        'int' => a.intelligence,
        'wis' => a.wisdom,
        'cha' => a.charisma,
        _ => 10,
      };

  AbilityScores _setScore(AbilityScores a, String ability, int v) =>
      switch (ability) {
        'str' => a.copyWith(strength: v),
        'dex' => a.copyWith(dexterity: v),
        'con' => a.copyWith(constitution: v),
        'int' => a.copyWith(intelligence: v),
        'wis' => a.copyWith(wisdom: v),
        'cha' => a.copyWith(charisma: v),
        _ => a,
      };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scores = draft.abilityScores;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Ability scores', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 4),
        Text('Assign the standard array ${standardArray.join(', ')}.',
            style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 12),
        for (final ability in _labels.keys)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              children: [
                SizedBox(
                    width: 110,
                    child: Text(_labels[ability]!,
                        style: Theme.of(context).textTheme.titleMedium)),
                DropdownButton<int>(
                  value: _scoreOf(scores, ability),
                  items: [
                    DropdownMenuItem(
                      value: _scoreOf(scores, ability),
                      child: Text('${_scoreOf(scores, ability)}'),
                    ),
                    for (final v in standardArray.toSet())
                      if (v != _scoreOf(scores, ability) &&
                          !_labels.keys
                              .where((other) => other != ability)
                              .any((other) => _scoreOf(scores, other) == v))
                        DropdownMenuItem(value: v, child: Text('$v')),
                  ],
                  onChanged: (v) => onChanged(
                    (c) => c.copyWith(
                      abilityScores: _setScore(
                          c.abilityScores, ability, v ?? 10),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Text(
                    'mod ${abilityModifier(_scoreOf(scores, ability)) >= 0 ? '+' : ''}${abilityModifier(_scoreOf(scores, ability))}'),
              ],
            ),
          ),
      ],
    );
  }
}

class _SkillsStep extends ConsumerWidget {
  const _SkillsStep({required this.draft, required this.onChanged});
  final Character draft;
  final void Function(Character Function(Character)) onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final skills = ref.watch(srdEntriesProvider('skills'));
    return skills.when(
      data: (allSkills) {
        final classPayload = draft.characterClass.index.isEmpty
            ? null
            : ref
                .watch(srdEntriesProvider('classes'))
                .maybeWhen(data: (l) => l, orElse: () => null)
                ?.firstWhereOrNull((c) => c.srdIndex == draft.characterClass.index)
                ?.payload;
        var choose = 2;
        var allowed = allSkills.map((s) => s.srdIndex).toList();
        final choices = classPayload?['proficiency_choices'] as List?;
        final profChoice = choices
            ?.where((p) => (p as Map)['type'] == 'proficiencies')
            .cast<Map>()
            .firstOrNull;
        if (profChoice != null) {
          choose = (profChoice['choose'] as num).toInt();
          final options =
              ((profChoice['from'] as Map)['options'] as List).cast<Map>();
          allowed = [
            for (final o in options)
              ((o['item'] as Map)['index'] as String).replaceFirst('skill-', '')
          ];
        }
        final selected =
            draft.skills.map((s) => s.skillId).toSet();
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('Skills', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 4),
            Text('Choose $choose skill${choose == 1 ? '' : 's'}.',
                style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 8),
            for (final skill in allSkills)
              if (allowed.contains(skill.srdIndex))
                CheckboxListTile(
                  value: selected.contains(skill.srdIndex),
                  title: Text(skill.name),
                  onChanged: (v) => onChanged((c) {
                    final ids = c.skills.map((s) => s.skillId).toSet();
                    if (v == true) {
                      if (ids.length >= choose) return c;
                      ids.add(skill.srdIndex);
                    } else {
                      ids.remove(skill.srdIndex);
                    }
                    return c.copyWith(
                      skills: [
                        for (final id in ids) SkillEntry(skillId: id),
                      ],
                    );
                  }),
                ),
          ],
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Failed to load skills: $e')),
    );
  }
}

class _EquipmentStep extends ConsumerStatefulWidget {
  const _EquipmentStep({required this.draft, required this.onChanged});
  final Character draft;
  final void Function(Character Function(Character)) onChanged;

  @override
  ConsumerState<_EquipmentStep> createState() => _EquipmentStepState();
}

class _EquipmentStepState extends ConsumerState<_EquipmentStep> {
  static const _currencyFields = <String>['cp', 'sp', 'ep', 'gp', 'pp'];

  final _searchController = TextEditingController();
  final _lastPushedCurrency = <String, int>{};
  late final Map<String, TextEditingController> _currencyControllers;
  Future<Result<List<SrdEntry>>>? _searchFuture;

  @override
  void initState() {
    super.initState();
    _currencyControllers = {
      for (final field in _currencyFields)
        field: TextEditingController(
          text: _currencyOf(widget.draft, field).toString(),
        ),
    };
  }

  @override
  void didUpdateWidget(covariant _EquipmentStep oldWidget) {
    super.didUpdateWidget(oldWidget);
    for (final field in _currencyFields) {
      final oldValue = _currencyOf(oldWidget.draft, field);
      final newValue = _currencyOf(widget.draft, field);
      if (oldValue != newValue && _lastPushedCurrency[field] != newValue) {
        _currencyControllers[field]!.text = newValue.toString();
      }
    }
    _lastPushedCurrency.clear();
  }

  void _search(String q) => setState(() {
        _searchFuture = q.trim().isEmpty
            ? null
            : ref.read(contentRepositoryProvider).search(q, 'equipment');
      });

  @override
  void dispose() {
    _searchController.dispose();
    for (final controller in _currencyControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final draft = widget.draft;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Equipment & currency',
            style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 12),
        Row(
          children: [
            for (final c in _currencyFields)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: TextFormField(
                    controller: _currencyControllers[c],
                    keyboardType: TextInputType.number,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    decoration: InputDecoration(
                        labelText: c.toUpperCase(), border: const OutlineInputBorder()),
                    validator: (v) {
                      final t = v?.trim() ?? '';
                      if (t.isEmpty) return null;
                      final parsed = int.tryParse(t);
                      return parsed == null || parsed < 0
                          ? 'Enter a non-negative whole number'
                          : null;
                    },
                    onChanged: (v) {
                      final t = v.trim();
                      final parsed = t.isEmpty ? 0 : int.tryParse(t);
                      if (parsed == null || parsed < 0) return;
                      _lastPushedCurrency[c] = parsed;
                      widget.onChanged((ch) => ch.copyWith(
                            currency: _withCurrency(ch.currency, c, parsed),
                          ));
                    },
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 16),
        Text('Add item', style: Theme.of(context).textTheme.titleMedium),
        TextField(
          controller: _searchController,
          decoration: const InputDecoration(
            hintText: 'Search equipment…',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.search),
          ),
          onChanged: _search,
        ),
        if (_searchFuture != null)
          FutureBuilder<Result<List<SrdEntry>>>(
            future: _searchFuture,
            builder: (context, snap) {
              final error = snap.data?.errorOrNull;
              if (error != null) return Text('Search failed: ${error.message}');
              final results = snap.data?.valueOrNull ?? const <SrdEntry>[];
              return SizedBox(
                height: 160,
                child: ListView(
                  children: [
                    for (final e in results.take(30))
                      ListTile(
                        dense: true,
                        title: Text(e.name),
                        trailing: const Icon(Icons.add),
                        onTap: () => widget.onChanged((ch) => ch.copyWith(
                              equipment: [
                                ...ch.equipment,
                                InventoryItem(
                                  id: newId(),
                                  ref: SrdRef(
                                      category: 'equipment',
                                      index: e.srdIndex,
                                      name: e.name),
                                  quantity: 1,
                                ),
                              ],
                            )),
                      ),
                  ],
                ),
              );
            },
          ),
        const SizedBox(height: 8),
        Text('Carried items (${draft.equipment.length})',
            style: Theme.of(context).textTheme.titleMedium),
        for (final item in draft.equipment)
          ListTile(
            dense: true,
            leading: Icon(item.equipped ? Icons.check_box : Icons.inventory_2_outlined),
            title: Text(item.ref.name),
            subtitle: Text('x${item.quantity}'),
            trailing: IconButton(
              icon: const Icon(Icons.remove_circle_outline),
              onPressed: () => widget.onChanged((ch) => ch.copyWith(
                    equipment: ch.equipment.where((i) => i.id != item.id).toList(),
                  )),
            ),
            onTap: () => widget.onChanged((ch) => ch.copyWith(
                  equipment: [
                    for (final i in ch.equipment)
                      if (i.id == item.id)
                        i.copyWith(equipped: !i.equipped)
                      else
                        i,
                  ],
                )),
          ),
      ],
    );
  }

  static int _currencyOf(Character c, String field) => switch (field) {
        'cp' => c.currency.cp,
        'sp' => c.currency.sp,
        'ep' => c.currency.ep,
        'gp' => c.currency.gp,
        'pp' => c.currency.pp,
        _ => 0,
      };

  static Currency _withCurrency(Currency cu, String field, int v) =>
      switch (field) {
        'cp' => cu.copyWith(cp: v),
        'sp' => cu.copyWith(sp: v),
        'ep' => cu.copyWith(ep: v),
        'gp' => cu.copyWith(gp: v),
        'pp' => cu.copyWith(pp: v),
        _ => cu,
      };
}

class _SpellsStep extends ConsumerStatefulWidget {
  const _SpellsStep({required this.draft, required this.onChanged});
  final Character draft;
  final void Function(Character Function(Character)) onChanged;

  @override
  ConsumerState<_SpellsStep> createState() => _SpellsStepState();
}

class _SpellsStepState extends ConsumerState<_SpellsStep> {
  final _searchController = TextEditingController();
  Future<Result<List<SrdEntry>>>? _searchFuture;

  void _search(String q) => setState(() {
        _searchFuture = q.trim().isEmpty
            ? null
            : ref.read(contentRepositoryProvider).search(q, 'spells');
      });

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final draft = widget.draft;
    final casting = draft.spellcasting;
    if (casting == null) return const SizedBox.shrink();
    final known = casting.knownSpells.toSet();
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Spells', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 4),
        Text('Spellcasting ability: ${casting.ability.toUpperCase()} · '
            'slots: ${casting.slots.map((s) => 'L${s.level}: ${s.remaining}/${s.total}').join(', ')}'),
        const SizedBox(height: 12),
        TextField(
          controller: _searchController,
          decoration: const InputDecoration(
            hintText: 'Search spells…',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.search),
          ),
          onChanged: _search,
        ),
        if (_searchFuture != null)
          FutureBuilder<Result<List<SrdEntry>>>(
            future: _searchFuture,
            builder: (context, snap) {
              final error = snap.data?.errorOrNull;
              if (error != null) return Text('Search failed: ${error.message}');
              final results = snap.data?.valueOrNull ?? const <SrdEntry>[];
              return SizedBox(
                height: 200,
                child: ListView(
                  children: [
                    for (final e in results.take(40))
                      CheckboxListTile(
                        value: known.contains(e.srdIndex),
                        title: Text(e.name),
                        subtitle: Text('level ${e.payload['level']}'),
                        onChanged: (v) => widget.onChanged((ch) {
                          final sp = ch.spellcasting;
                          if (sp == null) return ch;
                          final ids = sp.knownSpells.toSet();
                          if (v == true) {
                            ids.add(e.srdIndex);
                          } else {
                            ids.remove(e.srdIndex);
                          }
                          return ch.copyWith(
                            spellcasting: sp.copyWith(knownSpells: ids.toList()),
                          );
                        }),
                      ),
                  ],
                ),
              );
            },
          ),
        const SizedBox(height: 8),
        Text('Known spells (${known.length})',
            style: Theme.of(context).textTheme.titleMedium),
        Wrap(
          spacing: 6,
          children: [
            for (final id in known)
              Chip(
                label: Text(id),
                onDeleted: () => widget.onChanged((ch) {
                      final sp = ch.spellcasting;
                      if (sp == null) return ch;
                      return ch.copyWith(
                        spellcasting: sp.copyWith(
                          knownSpells: sp.knownSpells.where((k) => k != id).toList(),
                        ),
                      );
                    }),
              ),
          ],
        ),
      ],
    );
  }
}

class _ReviewStep extends StatelessWidget {
  const _ReviewStep({required this.draft});
  final Character draft;

  @override
  Widget build(BuildContext context) {
    final a = draft.abilityScores;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Review', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 12),
        _row('Name', draft.name.isEmpty ? '—' : draft.name),
        _row('Race', draft.race?.name ?? '—'),
        if (draft.subrace != null) _row('Subrace', draft.subrace!.name),
        _row('Class', draft.characterClass.name),
        if (draft.alignment != null) _row('Alignment', draft.alignment!),
        _row('Level', '${draft.level}'),
        _row('HP', '${draft.hitPoints.current}/${draft.hitPoints.max}'),
        _row('AC', '${draft.armorClass}'),
        _row('Speed', '${draft.speed} ft'),
        _row('Proficiency bonus', '+${draft.proficiencyBonus}'),
        const Divider(),
        _row('STR', '${a.strength} (${a.strengthModifier})'),
        _row('DEX', '${a.dexterity} (${a.dexterityModifier})'),
        _row('CON', '${a.constitution} (${a.constitutionModifier})'),
        _row('INT', '${a.intelligence} (${a.intelligenceModifier})'),
        _row('WIS', '${a.wisdom} (${a.wisdomModifier})'),
        _row('CHA', '${a.charisma} (${a.charismaModifier})'),
        const Divider(),
        _row('Skills', draft.skills.isEmpty
            ? '—'
            : draft.skills.map((s) => s.skillId).join(', ')),
        _row('Items', '${draft.equipment.length}'),
        if (draft.spellcasting != null)
          _row('Spells known', '${draft.spellcasting!.knownSpells.length}'),
        const SizedBox(height: 16),
        Text('Press Save to store the character locally.',
            style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }

  static Widget _row(String k, String v) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Row(children: [
          SizedBox(
              width: 130,
              child: Text(k, style: const TextStyle(fontWeight: FontWeight.w600))),
          Expanded(child: Text(v)),
        ]),
      );
}
