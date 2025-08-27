import 'package:flutter/material.dart';
import 'package:mall_connect/providers/cart_provider.dart';
import 'package:mall_connect/providers/store_provider.dart';
import 'package:mall_connect/providers/theme_provider.dart';
import 'package:mall_connect/providers/user_provider.dart';

class AppProvider with ChangeNotifier {
  final UserProvider userProvider = UserProvider();
  final StoreProvider storeProvider = StoreProvider();
  final CartProvider cartProvider = CartProvider();
  final ThemeProvider themeProvider = ThemeProvider();
  
  bool _isInitialized = false;
  bool _isLoading = false;
  String? _error;

  bool get isInitialized => _isInitialized;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Initialize all providers
  Future<void> init() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Initialize theme provider
      await themeProvider.init();
      
      // Initialize store provider (load stores, products, deals)
      await storeProvider.init();
      
      // Initialize user provider (check for stored user)
      await userProvider.init();
      
      // Initialize cart provider (load cart from storage)
      await cartProvider.loadCart();
      
      _isInitialized = true;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }
}