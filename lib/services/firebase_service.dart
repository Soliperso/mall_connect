// Firebase imports temporarily commented out for physical device testing
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:firebase_storage/firebase_storage.dart';

// Mock classes for testing without Firebase
class User {
  final String uid;
  User(this.uid);
}

class Timestamp {
  final int seconds;
  final int nanoseconds;
  
  Timestamp(this.seconds, this.nanoseconds);
  
  static Timestamp now() => Timestamp(DateTime.now().millisecondsSinceEpoch ~/ 1000, 0);
  DateTime toDate() => DateTime.fromMillisecondsSinceEpoch(seconds * 1000);
  static Timestamp fromDate(DateTime dateTime) => 
      Timestamp(dateTime.millisecondsSinceEpoch ~/ 1000, 0);
}

class Reference {
  final String path;
  Reference(this.path);
  Reference child(String path) => Reference('$this.path/$path');
}

class CollectionReference<T> {
  final String path;
  CollectionReference(this.path);
  
  String doc() => '${path}_${DateTime.now().millisecondsSinceEpoch}';
}

class FirebaseService {
  // Mock User
  User? _currentUser = User('mock_user_id');
  User? get currentUser => _currentUser;
  String? get currentUserId => _currentUser?.uid;

  // Collections
  CollectionReference<Map<String, dynamic>> get usersCollection =>
      CollectionReference<Map<String, dynamic>>('users');

  CollectionReference<Map<String, dynamic>> get storesCollection =>
      CollectionReference<Map<String, dynamic>>('stores');

  CollectionReference<Map<String, dynamic>> get productsCollection =>
      CollectionReference<Map<String, dynamic>>('products');

  CollectionReference<Map<String, dynamic>> get dealsCollection =>
      CollectionReference<Map<String, dynamic>>('deals');

  // Utilities
  String generateId(String collectionName) {
    return '${collectionName}_${DateTime.now().millisecondsSinceEpoch}';
  }

  // Timestamps
  Timestamp get currentTimestamp => Timestamp.now();
  DateTime timestampToDateTime(Timestamp timestamp) => timestamp.toDate();
  Timestamp dateTimeToTimestamp(DateTime dateTime) => Timestamp.fromDate(dateTime);

  // Storage References
  Reference getStorageReference(String path) => Reference(path);
  Reference getUserStorageRef(String userId) => getStorageReference('users/$userId');
  Reference getStoreStorageRef(String storeId) => getStorageReference('stores/$storeId');
  Reference getProductStorageRef(String productId) => getStorageReference('products/$productId');
  Reference getDealStorageRef(String dealId) => getStorageReference('deals/$dealId');
}