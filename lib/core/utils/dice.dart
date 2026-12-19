import 'dart:math';

/// Injectable RNG so dice rolls are deterministic in tests.
abstract class DiceRng {
  /// Returns a value in [0, maxExclusive).
  int nextInt(int maxExclusive);
}

class RandomDiceRng implements DiceRng {
  RandomDiceRng([Random? random]) : _random = random ?? Random();
  final Random _random;
  @override
  int nextInt(int maxExclusive) => _random.nextInt(maxExclusive);
}

class SeededDiceRng implements DiceRng {
  SeededDiceRng(int seed) : _random = Random(seed);
  final Random _random;
  @override
  int nextInt(int maxExclusive) => _random.nextInt(maxExclusive);
}

enum AdvantageMode { normal, advantage, disadvantage }

class DiceRoll {
  const DiceRoll({
    required this.notation,
    required this.dice,
    required this.modifier,
    required this.total,
  });

  final String notation;
  final List<int> dice;
  final int modifier;
  final int total;

  bool get isNat20 => dice.length == 1 && dice.first == 20;
  bool get isNat1 => dice.length == 1 && dice.first == 1;
}

/// Minimal dice-notation engine ("2d6+3", "1d20", "4d8-1").
/// The combat feature will build on this; kept dependency-free on purpose.
class Dice {
  Dice._();

  static final RegExp _notation = RegExp(r'^(\d{1,2})d(\d{1,3})\s*([+-]\s*\d{1,3})?$');

  static bool canParse(String notation) {
    final match = _notation.firstMatch(notation.trim());
    if (match == null) {
      return false;
    }
    final count = int.parse(match.group(1)!);
    final sides = int.parse(match.group(2)!);
    return count >= 1 && sides >= 2;
  }

  /// Rolls e.g. "2d6+3". Throws [FormatException] on invalid notation.
  static DiceRoll roll(String notation, {DiceRng? rng}) {
    final match = _notation.firstMatch(notation.trim());
    if (match == null) {
      throw FormatException('Invalid dice notation: "$notation"');
    }
    final r = rng ?? RandomDiceRng();
    final count = int.parse(match.group(1)!);
    final sides = int.parse(match.group(2)!);
    if (count < 1) throw FormatException('Dice count must be >= 1');
    if (sides < 2) throw FormatException('Dice sides must be >= 2');
    final modPart = match.group(3);
    final modifier = modPart == null ? 0 : int.parse(modPart.replaceAll(RegExp(r'\s'), ''));
    final dice = [for (var i = 0; i < count; i++) 1 + r.nextInt(sides)];
    final total = dice.fold<int>(0, (a, b) => a + b) + modifier;
    return DiceRoll(notation: notation.trim(), dice: dice, modifier: modifier, total: total);
  }

  /// Rolls a d20 honoring advantage / disadvantage (keeps highest / lowest).
  static DiceRoll d20({AdvantageMode mode = AdvantageMode.normal, DiceRng? rng}) {
    final r = rng ?? RandomDiceRng();
    if (mode == AdvantageMode.normal) {
      return roll('1d20', rng: r);
    }
    final a = 1 + r.nextInt(20);
    final b = 1 + r.nextInt(20);
    final keep = mode == AdvantageMode.advantage
        ? (a >= b ? a : b)
        : (a <= b ? a : b);
    return DiceRoll(
      notation: mode == AdvantageMode.advantage ? '2d20kh1' : '2d20kl1',
      dice: [a, b],
      modifier: 0,
      total: keep,
    );
  }
}
