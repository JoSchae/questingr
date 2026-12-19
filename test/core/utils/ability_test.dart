import 'package:flutter_test/flutter_test.dart';
import 'package:questingr/core/utils/ability.dart';

void main() {
  group('abilityModifier', () {
    test('matches floor((score - 10) / 2) for scores 1 through 20', () {
      const scores = [
        1, 2, 3, 4, 5, 6, 7, 8, 9, 10,
        11, 12, 13, 14, 15, 16, 17, 18, 19, 20,
      ];

      for (final score in scores) {
        expect(
          abilityModifier(score),
          ((score - 10) / 2).floor(),
          reason: 'score: $score',
        );
      }
    });

    test('handles odd low scores and boundary scores', () {
      const expectedModifiers = {
        1: -5,
        7: -2,
        9: -1,
        10: 0,
        20: 5,
      };

      expectedModifiers.forEach((score, expected) {
        expect(abilityModifier(score), expected, reason: 'score: $score');
      });
    });
  });
}
