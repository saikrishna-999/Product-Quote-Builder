import 'package:flutter_test/flutter_test.dart';
import 'package:product_quote_builder/models/line_item.dart';
import 'package:product_quote_builder/utils/calculations.dart';

void main() {
  group('Calculations', () {
    test('exclusive tax per item', () {
      final item = LineItem(
        name: 'A',
        quantity: 2,
        rate: 50,
        discount: 5,
        taxPercent: 10,
      );
      final t = Calculations.perItem(item, TaxMode.exclusive);
      // base = (50-5)*2 = 90
      expect(t.base, closeTo(90, 0.001));
      expect(t.tax, closeTo(9, 0.001));
      expect(t.total, closeTo(99, 0.001));
    });

    test('inclusive tax per item', () {
      final item = LineItem(
        name: 'B',
        quantity: 1,
        rate: 110,
        discount: 10,
        taxPercent: 10,
      );
      final t = Calculations.perItem(item, TaxMode.inclusive);
      // total entered ~ 100 inclusive; base extracted = total / 1.1 = 90.909..; tax = total - base
      expect(t.total, closeTo(100, 0.001));
      expect(t.base, closeTo(90.909, 0.01));
      expect(t.tax, closeTo(9.0909, 0.01));
    });

    test('summarize list', () {
      final items = [
        LineItem(quantity: 1, rate: 100, discount: 0, taxPercent: 20),
        LineItem(quantity: 2, rate: 50, discount: 0, taxPercent: 0),
      ];
      final s = Calculations.summarize(items, TaxMode.exclusive);
      expect(s.subtotal, closeTo(200, 0.001));
      expect(s.taxTotal, closeTo(20, 0.001));
      expect(s.grandTotal, closeTo(220, 0.001));
    });
  });
}
