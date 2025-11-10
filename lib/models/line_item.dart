class LineItem {
  String name;
  double quantity;
  double rate;
  double discount; // absolute amount per unit
  double taxPercent; // %

  LineItem({
    this.name = '',
    this.quantity = 0,
    this.rate = 0,
    this.discount = 0,
    this.taxPercent = 0,
  });

  LineItem copyWith({
    String? name,
    double? quantity,
    double? rate,
    double? discount,
    double? taxPercent,
  }) =>
      LineItem(
        name: name ?? this.name,
        quantity: quantity ?? this.quantity,
        rate: rate ?? this.rate,
        discount: discount ?? this.discount,
        taxPercent: taxPercent ?? this.taxPercent,
      );
}
