import 'line_item.dart';
import '../utils/calculations.dart';

enum QuoteStatus { draft, sent, accepted }

class Quote {
  String id;
  String clientName;
  String clientAddress;
  String clientReference;
  TaxMode taxMode;
  QuoteStatus status;
  DateTime createdAt;
  DateTime? sentAt;
  List<LineItem> items;

  Quote({
    String? id,
    this.clientName = '',
    this.clientAddress = '',
    this.clientReference = '',
    this.taxMode = TaxMode.exclusive,
    this.status = QuoteStatus.draft,
    DateTime? createdAt,
    this.sentAt,
    List<LineItem>? items,
  })  : id = id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        createdAt = createdAt ?? DateTime.now(),
        items = items ?? <LineItem>[];

  Map<String, dynamic> toJson() => {
        'id': id,
        'clientName': clientName,
        'clientAddress': clientAddress,
        'clientReference': clientReference,
        'taxMode': taxMode.name,
        'status': status.name,
        'createdAt': createdAt.toIso8601String(),
        'sentAt': sentAt?.toIso8601String(),
        'items': items
            .map((item) => {
                  'name': item.name,
                  'quantity': item.quantity,
                  'rate': item.rate,
                  'discount': item.discount,
                  'taxPercent': item.taxPercent,
                })
            .toList(),
      };

  factory Quote.fromJson(Map<String, dynamic> json) => Quote(
        id: json['id'] as String,
        clientName: json['clientName'] as String? ?? '',
        clientAddress: json['clientAddress'] as String? ?? '',
        clientReference: json['clientReference'] as String? ?? '',
        taxMode: TaxMode.values.firstWhere(
          (e) => e.name == json['taxMode'],
          orElse: () => TaxMode.exclusive,
        ),
        status: QuoteStatus.values.firstWhere(
          (e) => e.name == json['status'],
          orElse: () => QuoteStatus.draft,
        ),
        createdAt: DateTime.parse(json['createdAt'] as String),
        sentAt: json['sentAt'] != null
            ? DateTime.parse(json['sentAt'] as String)
            : null,
        items: (json['items'] as List<dynamic>?)
                ?.map((item) => LineItem(
                      name: item['name'] as String? ?? '',
                      quantity: (item['quantity'] as num?)?.toDouble() ?? 0,
                      rate: (item['rate'] as num?)?.toDouble() ?? 0,
                      discount: (item['discount'] as num?)?.toDouble() ?? 0,
                      taxPercent: (item['taxPercent'] as num?)?.toDouble() ?? 0,
                    ))
                .toList() ??
            [],
      );
}
