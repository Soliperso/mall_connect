import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:mall_connect/models/product_model.dart';
import 'package:mall_connect/services/mock_data_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartItem {
  final String id;
  final String productId;
  final String name;
  final double price;
  final String? imageUrl;
  final String storeId;
  final String storeName;
  int quantity;

  CartItem({
    required this.id,
    required this.productId,
    required this.name,
    required this.price,
    this.imageUrl,
    required this.storeId,
    required this.storeName,
    this.quantity = 1,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'productId': productId,
      'name': name,
      'price': price,
      'imageUrl': imageUrl,
      'storeId': storeId,
      'storeName': storeName,
      'quantity': quantity,
    };
  }

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: json['id'],
      productId: json['productId'],
      name: json['name'],
      price: json['price'],
      imageUrl: json['imageUrl'],
      storeId: json['storeId'],
      storeName: json['storeName'],
      quantity: json['quantity'],
    );
  }

  CartItem copyWith({
    String? id,
    String? productId,
    String? name,
    double? price,
    String? imageUrl,
    String? storeId,
    String? storeName,
    int? quantity,
  }) {
    return CartItem(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      name: name ?? this.name,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      storeId: storeId ?? this.storeId,
      storeName: storeName ?? this.storeName,
      quantity: quantity ?? this.quantity,
    );
  }
}

class CartProvider with ChangeNotifier {
  Map<String, CartItem> _items = {};
  bool _isLoading = false;
  String? _error;

  Map<String, CartItem> get items => {..._items};
  bool get isLoading => _isLoading;
  String? get error => _error;
  
  int get itemCount => _items.length;
  
  double get totalAmount {
    double total = 0.0;
    _items.forEach((_, item) {
      total += item.price * item.quantity;
    });
    return total;
  }

  // Load cart from local storage
  Future<void> loadCart() async {
    _isLoading = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final cartData = prefs.getString('cart');
      
      if (cartData != null) {
        final Map<String, dynamic> decodedData = json.decode(cartData);
        final Map<String, CartItem> loadedItems = {};
        
        decodedData.forEach((key, value) {
          loadedItems[key] = CartItem.fromJson(value);
        });
        
        _items = loadedItems;
      }
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Save cart to local storage
  Future<void> saveCart() async {
    try {
      final Map<String, dynamic> data = {};
      
      _items.forEach((key, value) {
        data[key] = value.toJson();
      });
      
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('cart', json.encode(data));
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // Add item to cart
  Future<void> addItem(ProductModel product, {int quantity = 1}) async {
    try {
      // Get store info
      final store = MockDataService().getStoreById(product.storeId);
      
      if (store == null) {
        throw Exception('Store not found');
      }

      if (_items.containsKey(product.id)) {
        // Update existing item quantity
        _items.update(
          product.id,
          (existingItem) => existingItem.copyWith(
            quantity: existingItem.quantity + quantity,
          ),
        );
      } else {
        // Add new item
        _items.putIfAbsent(
          product.id,
          () => CartItem(
            id: DateTime.now().toString(),
            productId: product.id,
            name: product.name,
            price: product.price,
            imageUrl: product.images.isNotEmpty ? product.images[0] : null,
            storeId: product.storeId,
            storeName: store.name,
            quantity: quantity,
          ),
        );
      }
      
      await saveCart();
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // Remove item from cart
  Future<void> removeItem(String productId) async {
    if (_items.containsKey(productId)) {
      _items.remove(productId);
      await saveCart();
      notifyListeners();
    }
  }

  // Update item quantity
  Future<void> updateItemQuantity(String productId, int quantity) async {
    if (quantity <= 0) {
      await removeItem(productId);
      return;
    }
    
    if (_items.containsKey(productId)) {
      _items.update(
        productId,
        (existingItem) => existingItem.copyWith(quantity: quantity),
      );
      await saveCart();
      notifyListeners();
    }
  }

  // Increment item quantity
  Future<void> incrementItemQuantity(String productId) async {
    if (_items.containsKey(productId)) {
      _items.update(
        productId,
        (existingItem) => existingItem.copyWith(quantity: existingItem.quantity + 1),
      );
      await saveCart();
      notifyListeners();
    }
  }

  // Decrement item quantity
  Future<void> decrementItemQuantity(String productId) async {
    if (_items.containsKey(productId)) {
      final currentQuantity = _items[productId]!.quantity;
      
      if (currentQuantity > 1) {
        _items.update(
          productId,
          (existingItem) => existingItem.copyWith(quantity: existingItem.quantity - 1),
        );
      } else {
        _items.remove(productId);
      }
      
      await saveCart();
      notifyListeners();
    }
  }

  // Clear cart
  Future<void> clearCart() async {
    _items = {};
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('cart');
    notifyListeners();
  }

  // Get cart items by store
  Map<String, List<CartItem>> getItemsByStore() {
    final Map<String, List<CartItem>> itemsByStore = {};
    
    _items.forEach((_, item) {
      if (!itemsByStore.containsKey(item.storeId)) {
        itemsByStore[item.storeId] = [];
      }
      itemsByStore[item.storeId]!.add(item);
    });
    
    return itemsByStore;
  }

  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }
}