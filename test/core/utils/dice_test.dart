import 'package:flutter_test/flutter_test.dart';
import 'package:questingr/core/utils/dice.dart';

void main() {
  group('Dice.canParse', () {
    test('accepts supported dice notation', () {
      const validNotations = [
        '1d20',
        '2d6+3',
        '1d20-1',
        '4d8 - 1',
        ' 12d100 + 25 ',
      ];

      for (final notation in validNotations) {
        expect(Dice.canParse(notation), isTrue, reason: notation);
      }
    });

    test('rejects malformed dice notation', () {
      const invalidNotations = [
        '',
        'abc',
        'd20',
        '1d',
        '1d20+',
        '123d6',
        '1d1000',
        '2d6+3junk',
        '0d6',
        '0d20',
        '1d0',
      ];

      for (final notation in invalidNotations) {
        expect(Dice.canParse(notation), isFalse, reason: notation);
      }
    });
  });

  group('Dice.roll', () {
    test('is deterministic for a seed and calculates the modified total', () {
      final first = Dice.roll('2d6+3', rng: SeededDiceRng(42));
      final second = Dice.roll('2d6+3', rng: SeededDiceRng(42));

      expect(first.dice, second.dice);
      expect(first.total, second.total);
      expect(first.dice, hasLength(2));
      for (final die in first.dice) {
        expect(die, inInclusiveRange(1, 6));
      }
      expect(first.modifier, 3);
      expect(first.total, first.dice.reduce((a, b) => a + b) + 3);
    });

    test('applies a negative modifier', () {
      final roll = Dice.roll('1d20-1', rng: SeededDiceRng(42));

      expect(roll.dice, hasLength(1));
      expect(roll.modifier, -1);
      expect(roll.total, roll.dice.single - 1);
    });

    test('throws FormatException for invalid notation', () {
      expect(() => Dice.roll('abc'), throwsA(isA<FormatException>()));
    });

    test('throws FormatException for invalid dice counts and sides', () {
      for (final notation in ['0d6', '1d0']) {
        expect(
          () => Dice.roll(notation),
          throwsA(isA<FormatException>()),
          reason: notation,
        );
      }
    });
  });

  group('Dice.d20', () {
    test('advantage keeps the higher of two seeded rolls', () {
      final roll = Dice.d20(
        mode: AdvantageMode.advantage,
        rng: SeededDiceRng(42),
      );

      expect(roll.dice, hasLength(2));
      final expected = roll.dice[0] >= roll.dice[1]
          ? roll.dice[0]
          : roll.dice[1];
      expect(roll.total, expected);
      expect(roll.modifier, 0);
    });

    test('disadvantage keeps the lower of two seeded rolls', () {
      final roll = Dice.d20(
        mode: AdvantageMode.disadvantage,
        rng: SeededDiceRng(42),
      );

      expect(roll.dice, hasLength(2));
      final expected = roll.dice[0] <= roll.dice[1]
          ? roll.dice[0]
          : roll.dice[1];
      expect(roll.total, expected);
      expect(roll.modifier, 0);
    });
  });

  group('DiceRoll natural-roll getters', () {
    test('identify natural 20s and natural 1s', () {
      const nat20 = DiceRoll(
        notation: '1d20',
        dice: [20],
        modifier: 0,
        total: 20,
      );
      const nat1 = DiceRoll(
        notation: '1d20',
        dice: [1],
        modifier: 0,
        total: 1,
      );
      const multipleDice = DiceRoll(
        notation: '2d20',
        dice: [20, 1],
        modifier: 0,
        total: 21,
      );

      expect(nat20.isNat20, isTrue);
      expect(nat20.isNat1, isFalse);
      expect(nat1.isNat20, isFalse);
      expect(nat1.isNat1, isTrue);
      expect(multipleDice.isNat20, isFalse);
      expect(multipleDice.isNat1, isFalse);
    });
  });
}
