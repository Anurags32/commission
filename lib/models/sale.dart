class Sale {
  final String id;
  final String agentId;
  final String productId;
  final int quantity;
  final double unitPrice;
  final double commission;
  final DateTime date;

  Sale({
    required this.id,
    required this.agentId,
    required this.productId,
    required this.quantity,
    required this.unitPrice,
    required this.commission,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'agentId': agentId,
      'productId': productId,
      'quantity': quantity,
      'unitPrice': unitPrice,
      'commission': commission,
      'date': date.toIso8601String(),
    };
  }

  factory Sale.fromMap(Map<String, dynamic> map) {
    return Sale(
      id: map['id'],
      agentId: map['agentId'],
      productId: map['productId'],
      quantity: map['quantity'],
      unitPrice: map['unitPrice'],
      commission: map['commission'],
      date: DateTime.parse(map['date']),
    );
  }

  Sale copyWith({
    String? id,
    String? agentId,
    String? productId,
    int? quantity,
    double? unitPrice,
    double? commission,
    DateTime? date,
  }) {
    return Sale(
      id: id ?? this.id,
      agentId: agentId ?? this.agentId,
      productId: productId ?? this.productId,
      quantity: quantity ?? this.quantity,
      unitPrice: unitPrice ?? this.unitPrice,
      commission: commission ?? this.commission,
      date: date ?? this.date,
    );
  }
}
