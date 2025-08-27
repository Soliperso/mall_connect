import 'package:flutter/material.dart';
import 'package:mall_connect/models/user_model.dart';
import 'package:mall_connect/services/mock_data_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserProvider extends ChangeNotifier {
  UserModel? _currentUser;
  bool _isLoading = false;
  String? _error;

  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isLoggedIn => _currentUser != null;
  bool get isCustomer => _currentUser?.role == UserRole.customer;
  bool get isStoreOwner => _currentUser?.role == UserRole.storeOwner;

  // Initialize user state from storage if available
  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final userEmail = prefs.getString('user_email');
    
    if (userEmail != null) {
      await login(userEmail, 'password123'); // Auto-login with saved email
    }
  }

  // Login user
  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate network delay
      await Future.delayed(const Duration(seconds: 1));

      // For demo, we're using hardcoded credentials
      if (email == 'customer@example.com' || email == 'storeowner@example.com') {
        // Find user in mock data
        final users = MockDataService().users;
        final user = users.firstWhere(
          (user) => user.email == email,
          orElse: () => throw Exception('User not found'),
        );
        
        _currentUser = user;
        
        // Save login state
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('user_email', email);
        
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        throw Exception('Invalid email or password');
      }
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Register user
  Future<bool> register(String name, String email, String password, UserRole role) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate network delay
      await Future.delayed(const Duration(seconds: 1));

      // For demo purposes, we'll just set the current user
      // In a real app, this would create a new user in the backend
      _currentUser = UserModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        email: email,
        name: name,
        role: role,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        favoriteStores: [],
        favoriteDeals: [],
      );

      // Save login state
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user_email', email);

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Logout user
  Future<void> logout() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Clear user data
      _currentUser = null;
      
      // Clear stored login state
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('user_email');
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Update user profile
  Future<bool> updateProfile({
    String? name,
    String? phoneNumber,
    String? profileImageUrl,
  }) async {
    if (_currentUser == null) return false;
    
    _isLoading = true;
    notifyListeners();

    try {
      // Simulate network delay
      await Future.delayed(const Duration(milliseconds: 500));

      _currentUser = _currentUser!.copyWith(
        name: name ?? _currentUser!.name,
        phoneNumber: phoneNumber ?? _currentUser!.phoneNumber,
        profileImageUrl: profileImageUrl ?? _currentUser!.profileImageUrl,
        updatedAt: DateTime.now(),
      );

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Toggle store favorite status
  Future<bool> toggleFavoriteStore(String storeId) async {
    if (_currentUser == null || _currentUser!.role != UserRole.customer) return false;
    
    try {
      List<String> updatedFavorites = List.from(_currentUser!.favoriteStores ?? []);
      
      if (updatedFavorites.contains(storeId)) {
        updatedFavorites.remove(storeId);
      } else {
        updatedFavorites.add(storeId);
      }
      
      _currentUser = _currentUser!.copyWith(
        favoriteStores: updatedFavorites,
        updatedAt: DateTime.now(),
      );
      
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  // Toggle deal favorite status
  Future<bool> toggleFavoriteDeal(String dealId) async {
    if (_currentUser == null || _currentUser!.role != UserRole.customer) return false;
    
    try {
      List<String> updatedFavorites = List.from(_currentUser!.favoriteDeals ?? []);
      
      if (updatedFavorites.contains(dealId)) {
        updatedFavorites.remove(dealId);
      } else {
        updatedFavorites.add(dealId);
      }
      
      _currentUser = _currentUser!.copyWith(
        favoriteDeals: updatedFavorites,
        updatedAt: DateTime.now(),
      );
      
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  // Check if a store is in favorites
  bool isStoreFavorite(String storeId) {
    if (_currentUser == null || _currentUser!.favoriteStores == null) return false;
    return _currentUser!.favoriteStores!.contains(storeId);
  }

  // Check if a deal is in favorites
  bool isDealFavorite(String dealId) {
    if (_currentUser == null || _currentUser!.favoriteDeals == null) return false;
    return _currentUser!.favoriteDeals!.contains(dealId);
  }

  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }
}