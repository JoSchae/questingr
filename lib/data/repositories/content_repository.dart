import '../../core/error/result.dart';
import '../models/srd_entry.dart';

/// Reference-content access (SRD races/classes/spells/…).
/// Phase 1 serves it from the local DB seeded from bundled assets; later a
/// remote content table can replace this with the same interface.
abstract class ContentRepository {
  Future<Result<List<SrdEntry>>> entries(String category);

  /// Searches entries by name, filtered to one SRD category.
  Future<Result<List<SrdEntry>>> search(String query, String category);

  /// Seeds the local DB from bundled assets if empty. Returns entry count.
  Future<Result<int>> seedIfEmpty();
}
