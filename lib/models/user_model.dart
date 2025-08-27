enum UserRole { customer, storeOwner }

class UserModel {
  final String id;
  final String email;
  final String name;
  final String? phoneNumber;
  final String? profileImageUrl;
  final UserRole role;
  final String? storeId; // Only for store owners
  final List<String>? favoriteStores; // Only for customers
  final List<String>? favoriteDeals; // Only for customers
  final DateTime createdAt;
  final DateTime updatedAt;

  UserModel({
    required this.id,
    required this.email,
    required this.name,
    this.phoneNumber,
    this.profileImageUrl,
    required this.role,
    this.storeId,
    this.favoriteStores,
    this.favoriteDeals,
    required this.createdAt,
    required this.updatedAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      email: json['email'],
      name: json['name'],
      phoneNumber: json['phoneNumber'],
      profileImageUrl: json['profileImageUrl'],
      role: UserRole.values.firstWhere(
        (role) => role.toString() == 'UserRole.${json['role']}',
        orElse: () => UserRole.customer,
      ),
      storeId: json['storeId'],
      favoriteStores: json['favoriteStores'] != null
          ? List<String>.from(json['favoriteStores'])
          : null,
      favoriteDeals: json['favoriteDeals'] != null
          ? List<String>.from(json['favoriteDeals'])
          : null,
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'phoneNumber': phoneNumber,
      'profileImageUrl': profileImageUrl,
      'role': role.toString().split('.').last,
      'storeId': storeId,
      'favoriteStores': favoriteStores,
      'favoriteDeals': favoriteDeals,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  UserModel copyWith({
    String? id,
    String? email,
    String? name,
    String? phoneNumber,
    String? profileImageUrl,
    UserRole? role,
    String? storeId,
    List<String>? favoriteStores,
    List<String>? favoriteDeals,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      role: role ?? this.role,
      storeId: storeId ?? this.storeId,
      favoriteStores: favoriteStores ?? this.favoriteStores,
      favoriteDeals: favoriteDeals ?? this.favoriteDeals,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}