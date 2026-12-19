import '../../core/error/result.dart';
import '../models/character.dart';

/// Storage-agnostic character persistence.
///
/// Phase 1 binds the local (drift) implementation; the future remote/sync
/// implementation drops in behind this interface with zero UI changes —
/// that swap happens in exactly one provider in `core/di/providers.dart`.
abstract class CharacterRepository {
  Stream<List<Character>> watchAll();
  Future<Result<Character>> getById(String id);

  /// Creates or updates [character]. Returns the saved (touched) character.
  Future<Result<Character>> save(Character character);

  Future<Result<void>> delete(String id);
}
