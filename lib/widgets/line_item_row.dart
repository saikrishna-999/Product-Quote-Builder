import 'package:flutter/material.dart';
import '../models/line_item.dart';

class LineItemRow extends StatefulWidget {
  final LineItem item;
  final int index;
  final void Function(LineItem updated) onChanged;
  final VoidCallback onRemove;

  const LineItemRow({
    super.key,
    required this.item,
    required this.index,
    required this.onChanged,
    required this.onRemove,
  });

  @override
  State<LineItemRow> createState() => _LineItemRowState();
}

class _LineItemRowState extends State<LineItemRow> {
  late TextEditingController _nameController;
  late TextEditingController _qtyController;
  late TextEditingController _rateController;
  late TextEditingController _discountController;
  late TextEditingController _taxController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.item.name);
    _qtyController = TextEditingController(
      text: widget.item.quantity == 0
          ? ''
          : widget.item.quantity.toStringAsFixed(
              (widget.item.quantity % 1 == 0) ? 0 : 2,
            ),
    );
    _rateController = TextEditingController(
      text: widget.item.rate == 0 ? '' : widget.item.rate.toStringAsFixed(2),
    );
    _discountController = TextEditingController(
      text: widget.item.discount == 0
          ? ''
          : widget.item.discount.toStringAsFixed(2),
    );
    _taxController = TextEditingController(
      text: widget.item.taxPercent == 0
          ? ''
          : widget.item.taxPercent.toStringAsFixed(2),
    );
  }

  @override
  void didUpdateWidget(LineItemRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Only update controllers if the item changes externally AND the controller isn't focused
    if (oldWidget.item.name != widget.item.name &&
        !_nameController.selection.isValid) {
      _nameController.text = widget.item.name;
    }
    // Don't update numeric fields while user is typing
    // Only update if value changed AND controller text doesn't match current input
    final currentQty =
        double.tryParse(_qtyController.text.replaceAll(',', '.')) ?? 0;
    if ((widget.item.quantity - currentQty).abs() > 0.0001 &&
        !_qtyController.selection.isValid) {
      _qtyController.text = widget.item.quantity.toStringAsFixed(
        (widget.item.quantity % 1 == 0) ? 0 : 2,
      );
    }
    final currentRate =
        double.tryParse(_rateController.text.replaceAll(',', '.')) ?? 0;
    if ((widget.item.rate - currentRate).abs() > 0.0001 &&
        !_rateController.selection.isValid) {
      _rateController.text = widget.item.rate.toStringAsFixed(2);
    }
    final currentDiscount =
        double.tryParse(_discountController.text.replaceAll(',', '.')) ?? 0;
    if ((widget.item.discount - currentDiscount).abs() > 0.0001 &&
        !_discountController.selection.isValid) {
      _discountController.text = widget.item.discount.toStringAsFixed(2);
    }
    final currentTax =
        double.tryParse(_taxController.text.replaceAll(',', '.')) ?? 0;
    if ((widget.item.taxPercent - currentTax).abs() > 0.0001 &&
        !_taxController.selection.isValid) {
      _taxController.text = widget.item.taxPercent.toStringAsFixed(2);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _qtyController.dispose();
    _rateController.dispose();
    _discountController.dispose();
    _taxController.dispose();
    super.dispose();
  }

  double _parseNum(String v) => double.tryParse(v.replaceAll(',', '.')) ?? 0;

  @override
  Widget build(BuildContext context) {
    const gap = SizedBox(width: 4);
    const textStyle = TextStyle(fontSize: 13);
    const labelStyle = TextStyle(fontSize: 11);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4.0),
        child: Row(
          children: [
            SizedBox(
              width: 140,
              child: TextFormField(
                controller: _nameController,
                style: textStyle,
                decoration: InputDecoration(
                  labelText: 'Product/Service',
                  labelStyle: labelStyle,
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                ),
                onChanged: (v) =>
                    widget.onChanged(widget.item.copyWith(name: v)),
              ),
            ),
            gap,
            SizedBox(
              width: 55,
              child: TextFormField(
                controller: _qtyController,
                style: textStyle,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: 'Qty',
                  hintText: '1',
                  labelStyle: labelStyle,
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
                ),
                onChanged: (v) => widget
                    .onChanged(widget.item.copyWith(quantity: _parseNum(v))),
              ),
            ),
            gap,
            SizedBox(
              width: 65,
              child: TextFormField(
                controller: _rateController,
                style: textStyle,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: 'Rate',
                  hintText: '0.00',
                  labelStyle: labelStyle,
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
                ),
                onChanged: (v) =>
                    widget.onChanged(widget.item.copyWith(rate: _parseNum(v))),
              ),
            ),
            gap,
            SizedBox(
              width: 65,
              child: TextFormField(
                controller: _discountController,
                style: textStyle,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: 'Disc',
                  hintText: '0.00',
                  labelStyle: labelStyle,
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
                ),
                onChanged: (v) => widget
                    .onChanged(widget.item.copyWith(discount: _parseNum(v))),
              ),
            ),
            gap,
            SizedBox(
              width: 55,
              child: TextFormField(
                controller: _taxController,
                style: textStyle,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: 'Tax%',
                  hintText: '0.00',
                  labelStyle: labelStyle,
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
                ),
                onChanged: (v) => widget
                    .onChanged(widget.item.copyWith(taxPercent: _parseNum(v))),
              ),
            ),
            IconButton(
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              tooltip: 'Remove',
              onPressed: widget.onRemove,
              icon: const Icon(Icons.delete_outline, size: 20),
            ),
          ],
        ),
      ),
    );
  }
}
