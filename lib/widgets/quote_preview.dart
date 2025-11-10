import 'package:flutter/material.dart';
import '../models/quote.dart';
import '../utils/calculations.dart';

class QuotePreview extends StatelessWidget {
  final Quote quote;

  const QuotePreview({super.key, required this.quote});

  @override
  Widget build(BuildContext context) {
    final totals = Calculations.summarize(quote.items, quote.taxMode);
    String fmt(double v) => v.toStringAsFixed(2);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text('QUOTE', style: Theme.of(context).textTheme.headlineSmall),
                const Spacer(),
                Text(
                  'Status: Draft',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              quote.clientName,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Text(quote.clientAddress),
            if (quote.clientReference.isNotEmpty)
              Text('Ref: ${quote.clientReference}'),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 8),
            _itemsTable(context),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerRight,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('Subtotal: ${fmt(totals.subtotal)}'),
                  Text('Tax: ${fmt(totals.taxTotal)}'),
                  Text(
                    'Grand Total: ${fmt(totals.grandTotal)}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _itemsTable(BuildContext context) {
    String fmt(double v) => v.toStringAsFixed(2);
    return DataTable(
      columns: const [
        DataColumn(label: Text('Item')),
        DataColumn(label: Text('Qty')),
        DataColumn(label: Text('Rate')),
        DataColumn(label: Text('Disc')),
        DataColumn(label: Text('Tax %')),
        DataColumn(label: Text('Total')),
      ],
      rows: [
        for (final it in quote.items)
          () {
            final t = Calculations.perItem(it, quote.taxMode);
            return DataRow(
              cells: [
                DataCell(Text(it.name)),
                DataCell(
                  Text(
                    it.quantity.toStringAsFixed((it.quantity % 1 == 0) ? 0 : 2),
                  ),
                ),
                DataCell(Text(fmt(it.rate))),
                DataCell(Text(fmt(it.discount))),
                DataCell(Text(it.taxPercent.toStringAsFixed(2))),
                DataCell(Text(fmt(t.total))),
              ],
            );
          }(),
      ],
    );
  }
}
