class Product {
  final String id;
  final String name;
  final String category;
  final double basePrice;
  final double commissionRate; // percentage (e.g., 5.0 for 5%)

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.basePrice,
    required this.commissionRate,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'basePrice': basePrice,
      'commissionRate': commissionRate,
    };
  }

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'],
      name: map['name'],
      category: map['category'],
      basePrice: map['basePrice'],
      commissionRate: map['commissionRate'],
    );
  }

  Product copyWith({
    String? id,
    String? name,
    String? category,
    double? basePrice,
    double? commissionRate,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      basePrice: basePrice ?? this.basePrice,
      commissionRate: commissionRate ?? this.commissionRate,
    );
  }
}
