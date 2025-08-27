enum DealStatus { active, upcoming, expired }

class DealModel {
  final String id;
  final String title;
  final String description;
  final String storeId;
  final String? storeName; // For convenience
  final String? storeLogoUrl; // For convenience
  final double discountPercentage;
  final List<String>? productIds; // If the deal applies to specific products
  final String? imageUrl;
  final DateTime startDate;
  final DateTime endDate;
  final DealStatus status;
  final bool isHotDeal;
  final DateTime createdAt;
  final DateTime updatedAt;

  DealModel({
    required this.id,
    required this.title,
    required this.description,
    required this.storeId,
    this.storeName,
    this.storeLogoUrl,
    required this.discountPercentage,
    this.productIds,
    this.imageUrl,
    required this.startDate,
    required this.endDate,
    required this.status,
    this.isHotDeal = false,
    required this.createdAt,
    required this.updatedAt,
  });

  factory DealModel.fromJson(Map<String, dynamic> json) {
    return DealModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      storeId: json['storeId'],
      storeName: json['storeName'],
      storeLogoUrl: json['storeLogoUrl'],
      discountPercentage: json['discountPercentage'].toDouble(),
      productIds: json['productIds'] != null
          ? List<String>.from(json['productIds'])
          : null,
      imageUrl: json['imageUrl'],
      startDate: DateTime.parse(json['startDate']),
      endDate: DateTime.parse(json['endDate']),
      status: DealStatus.values.firstWhere(
        (status) => status.toString() == 'DealStatus.${json['status']}',
        orElse: () => DealStatus.active,
      ),
      isHotDeal: json['isHotDeal'] ?? false,
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'storeId': storeId,
      'storeName': storeName,
      'storeLogoUrl': storeLogoUrl,
      'discountPercentage': discountPercentage,
      'productIds': productIds,
      'imageUrl': imageUrl,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
      'status': status.toString().split('.').last,
      'isHotDeal': isHotDeal,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  DealModel copyWith({
    String? id,
    String? title,
    String? description,
    String? storeId,
    String? storeName,
    String? storeLogoUrl,
    double? discountPercentage,
    List<String>? productIds,
    String? imageUrl,
    DateTime? startDate,
    DateTime? endDate,
    DealStatus? status,
    bool? isHotDeal,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return DealModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      storeId: storeId ?? this.storeId,
      storeName: storeName ?? this.storeName,
      storeLogoUrl: storeLogoUrl ?? this.storeLogoUrl,
      discountPercentage: discountPercentage ?? this.discountPercentage,
      productIds: productIds ?? this.productIds,
      imageUrl: imageUrl ?? this.imageUrl,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      status: status ?? this.status,
      isHotDeal: isHotDeal ?? this.isHotDeal,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  // Helper method to determine current status based on dates
  DealStatus getCurrentStatus() {
    final now = DateTime.now();
    if (now.isBefore(startDate)) {
      return DealStatus.upcoming;
    } else if (now.isAfter(endDate)) {
      return DealStatus.expired;
    } else {
      return DealStatus.active;
    }
  }
}