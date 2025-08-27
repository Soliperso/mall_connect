class StoreModel {
  final String id;
  final String name;
  final String description;
  final String category;
  final String logoUrl;
  final String? bannerUrl;
  final String ownerId;
  final String location;
  final String contactEmail;
  final String? contactPhone;
  final List<String>? images;
  final Map<String, dynamic>? operatingHours;
  final bool isFeatured;
  final DateTime createdAt;
  final DateTime updatedAt;

  StoreModel({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.logoUrl,
    this.bannerUrl,
    required this.ownerId,
    required this.location,
    required this.contactEmail,
    this.contactPhone,
    this.images,
    this.operatingHours,
    this.isFeatured = false,
    required this.createdAt,
    required this.updatedAt,
  });

  factory StoreModel.fromJson(Map<String, dynamic> json) {
    return StoreModel(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      category: json['category'],
      logoUrl: json['logoUrl'],
      bannerUrl: json['bannerUrl'],
      ownerId: json['ownerId'],
      location: json['location'],
      contactEmail: json['contactEmail'],
      contactPhone: json['contactPhone'],
      images: json['images'] != null
          ? List<String>.from(json['images'])
          : null,
      operatingHours: json['operatingHours'],
      isFeatured: json['isFeatured'] ?? false,
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'category': category,
      'logoUrl': logoUrl,
      'bannerUrl': bannerUrl,
      'ownerId': ownerId,
      'location': location,
      'contactEmail': contactEmail,
      'contactPhone': contactPhone,
      'images': images,
      'operatingHours': operatingHours,
      'isFeatured': isFeatured,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  StoreModel copyWith({
    String? id,
    String? name,
    String? description,
    String? category,
    String? logoUrl,
    String? bannerUrl,
    String? ownerId,
    String? location,
    String? contactEmail,
    String? contactPhone,
    List<String>? images,
    Map<String, dynamic>? operatingHours,
    bool? isFeatured,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return StoreModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      category: category ?? this.category,
      logoUrl: logoUrl ?? this.logoUrl,
      bannerUrl: bannerUrl ?? this.bannerUrl,
      ownerId: ownerId ?? this.ownerId,
      location: location ?? this.location,
      contactEmail: contactEmail ?? this.contactEmail,
      contactPhone: contactPhone ?? this.contactPhone,
      images: images ?? this.images,
      operatingHours: operatingHours ?? this.operatingHours,
      isFeatured: isFeatured ?? this.isFeatured,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}