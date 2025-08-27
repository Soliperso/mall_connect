class ProductModel {
  final String id;
  final String name;
  final String description;
  final double price;
  final String category;
  final int quantity;
  final String storeId;
  final List<String> images;
  final bool isAvailable;
  final Map<String, dynamic>? attributes;
  final DateTime createdAt;
  final DateTime updatedAt;

  ProductModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.quantity,
    required this.storeId,
    required this.images,
    this.isAvailable = true,
    this.attributes,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      price: json['price'].toDouble(),
      category: json['category'],
      quantity: json['quantity'],
      storeId: json['storeId'],
      images: List<String>.from(json['images']),
      isAvailable: json['isAvailable'] ?? true,
      attributes: json['attributes'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'category': category,
      'quantity': quantity,
      'storeId': storeId,
      'images': images,
      'isAvailable': isAvailable,
      'attributes': attributes,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  ProductModel copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    String? category,
    int? quantity,
    String? storeId,
    List<String>? images,
    bool? isAvailable,
    Map<String, dynamic>? attributes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ProductModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      category: category ?? this.category,
      quantity: quantity ?? this.quantity,
      storeId: storeId ?? this.storeId,
      images: images ?? this.images,
      isAvailable: isAvailable ?? this.isAvailable,
      attributes: attributes ?? this.attributes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}