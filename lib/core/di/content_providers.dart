import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/models/srd_entry.dart';
import '../../data/repositories/content_repository.dart';
import 'providers.dart';

part 'content_providers.g.dart';

/// Loads one SRD category (races, classes, spells, …) through the
/// storage-agnostic [ContentRepository].
@riverpod
Future<List<SrdEntry>> srdEntries(Ref ref, String category) async {
  final r = await ref.watch(contentRepositoryProvider).entries(category);
  return r.fold((list) => list, (e) => Future.error(e.message));
}
