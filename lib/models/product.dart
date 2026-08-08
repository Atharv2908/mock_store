class Product {
  final String id;
  final String storeId;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final int stockQty;
  final DateTime updatedAt;

  Product({
    required this.id,
    required this.storeId,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.stockQty,
    required this.updatedAt,
  });

  bool get inStock => stockQty > 0;

  factory Product.fromMap(String id, Map<String, dynamic> map) {
    return Product(
      id: id,
      storeId: map['storeId'] as String? ?? '',
      name: map['name'] as String? ?? '',
      description: map['description'] as String? ?? '',
      price: (map['price'] as num?)?.toDouble() ?? 0.0,
      imageUrl: map['imageUrl'] as String? ?? '',
      stockQty: (map['stockQty'] as num?)?.toInt() ?? 0,
      updatedAt: map['updatedAt'] != null
          ? DateTime.parse(map['updatedAt'] as String)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'storeId': storeId,
      'name': name,
      'description': description,
      'price': price,
      'imageUrl': imageUrl,
      'stockQty': stockQty,
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  Product copyWith({
    String? name,
    String? description,
    double? price,
    String? imageUrl,
    int? stockQty,
  }) {
    return Product(
      id: id,
      storeId: storeId,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      stockQty: stockQty ?? this.stockQty,
      updatedAt: DateTime.now(),
    );
  }
}