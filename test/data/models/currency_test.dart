import 'package:flutter_test/flutter_test.dart';
import 'package:questingr/data/models/currency.dart';

void main() {
  group('Currency.inGoldPieces', () {
    test('converts every denomination using 5e conversion rates', () {
      const currency = Currency(cp: 12, sp: 7, ep: 1, gp: 25, pp: 2);

      expect(currency.inGoldPieces, closeTo(46.32, 1e-9));
    });

    test('converts electrum pieces at two per gold piece', () {
      const currency = Currency(ep: 5);

      expect(currency.inGoldPieces, 2.5);
    });

    test('returns zero for an empty currency', () {
      const currency = Currency();

      expect(currency.inGoldPieces, 0);
    });
  });
}
