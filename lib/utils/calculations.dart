import '../models/line_item.dart';

enum TaxMode { exclusive, inclusive }

class ItemTotals {
  final double base; // before tax
  final double tax; // tax amount
  final double total; // after tax (or equal to base in inclusive mode)

  const ItemTotals({
    required this.base,
    required this.tax,
    required this.total,
  });
}

class QuoteTotals {
  final double subtotal; // sum of bases
  final double
  taxTotal; // sum of tax amounts (exclusive mode) or derived for inclusive
  final double grandTotal; // subtotal + taxTotal (exclusive) or sum of totals

  const QuoteTotals({
    required this.subtotal,
    required this.taxTotal,
    required this.grandTotal,
  });
}

class Calculations {
  static double _sanitize(double v) => v.isNaN || v.isInfinite ? 0 : v;

  // base = max(rate - discount, 0) * quantity
  static double baseAmount(LineItem item) {
    final unit = (item.rate - item.discount).clamp(0, double.infinity);
    final base = unit * item.quantity;
    return _sanitize(base);
  }

  static ItemTotals perItem(LineItem item, TaxMode mode) {
    final base = baseAmount(item);
    final taxPct = (item.taxPercent).clamp(0, 1000) / 100.0;

    if (mode == TaxMode.exclusive) {
      final tax = base * taxPct;
      final total = base + tax;
      return ItemTotals(base: base, tax: tax, total: total);
    } else {
      // inclusive: rate assumed tax-inclusive, show base as pre-tax estimation
      // tax extracted from total: total = base + tax => tax = total * pct / (1 + pct)
      final total =
          base; // Here base computed from (rate - discount) * qty which is inclusive
      final tax = taxPct > 0 ? total * (taxPct / (1 + taxPct)) : 0.0;
      final preTaxBase = total - tax;
      return ItemTotals(base: preTaxBase, tax: tax, total: total);
    }
  }

  static QuoteTotals summarize(List<LineItem> items, TaxMode mode) {
    double subtotal = 0, taxTotal = 0, grand = 0;
    for (final it in items) {
      final t = perItem(it, mode);
      subtotal += t.base;
      taxTotal += t.tax;
      grand += t.total;
    }
    return QuoteTotals(
      subtotal: _sanitize(subtotal),
      taxTotal: _sanitize(taxTotal),
      grandTotal: _sanitize(grand),
    );
  }
}
