import 'package:flutter/material.dart';
import 'package:mall_connect/models/deal_model.dart';
import 'package:mall_connect/models/product_model.dart';
import 'package:mall_connect/models/store_model.dart';
import 'package:mall_connect/services/mock_data_service.dart';

class StoreProvider with ChangeNotifier {
  List<StoreModel> _stores = [];
  List<ProductModel> _products = [];
  List<DealModel> _deals = [];
  
  bool _isLoading = false;
  String? _error;

  List<StoreModel> get stores => [..._stores];
  List<ProductModel> get products => [..._products];
  List<DealModel> get deals => [..._deals];
  
  List<StoreModel> get featuredStores => _stores.where((store) => store.isFeatured).toList();
  List<DealModel> get hotDeals => _deals.where((deal) => deal.isHotDeal && deal.status == DealStatus.active).toList();
  List<DealModel> get activeDeals => _deals.where((deal) => deal.status == DealStatus.active).toList();
  List<DealModel> get upcomingDeals => _deals.where((deal) => deal.status == DealStatus.upcoming).toList();
  
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Initialize store data
  Future<void> init() async {
    await fetchAllData();
  }

  // Fetch all data
  Future<void> fetchAllData() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate network delay
      await Future.delayed(const Duration(seconds: 1));

      // Get data from mock service
      _stores = MockDataService().stores;
      _products = MockDataService().products;
      _deals = MockDataService().deals;

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Get store by ID
  StoreModel? getStoreById(String storeId) {
    try {
      return _stores.firstWhere((store) => store.id == storeId);
    } catch (e) {
      return null;
    }
  }

  // Get products by store
  List<ProductModel> getProductsByStore(String storeId) {
    return _products.where((product) => product.storeId == storeId).toList();
  }

  // Get deals by store
  List<DealModel> getDealsByStore(String storeId) {
    return _deals.where((deal) => deal.storeId == storeId).toList();
  }

  // Get product by ID
  ProductModel? getProductById(String productId) {
    try {
      return _products.firstWhere((product) => product.id == productId);
    } catch (e) {
      return null;
    }
  }

  // Get deal by ID
  DealModel? getDealById(String dealId) {
    try {
      return _deals.firstWhere((deal) => deal.id == dealId);
    } catch (e) {
      return null;
    }
  }

  // Get stores by category
  List<StoreModel> getStoresByCategory(String category) {
    return _stores.where((store) => store.category == category).toList();
  }

  // Get products by category
  List<ProductModel> getProductsByCategory(String category) {
    return _products.where((product) => product.category == category).toList();
  }

  // Search stores
  List<StoreModel> searchStores(String query) {
    final lowercaseQuery = query.toLowerCase();
    return _stores.where((store) => 
      store.name.toLowerCase().contains(lowercaseQuery) ||
      store.description.toLowerCase().contains(lowercaseQuery) ||
      store.category.toLowerCase().contains(lowercaseQuery)
    ).toList();
  }

  // Search products
  List<ProductModel> searchProducts(String query) {
    final lowercaseQuery = query.toLowerCase();
    return _products.where((product) => 
      product.name.toLowerCase().contains(lowercaseQuery) ||
      product.description.toLowerCase().contains(lowercaseQuery) ||
      product.category.toLowerCase().contains(lowercaseQuery)
    ).toList();
  }

  // Search deals
  List<DealModel> searchDeals(String query) {
    final lowercaseQuery = query.toLowerCase();
    return _deals.where((deal) => 
      deal.title.toLowerCase().contains(lowercaseQuery) ||
      deal.description.toLowerCase().contains(lowercaseQuery) ||
      (deal.storeName != null && deal.storeName!.toLowerCase().contains(lowercaseQuery))
    ).toList();
  }

  // Add new product (for store owners)
  Future<bool> addProduct(ProductModel product) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate network delay
      await Future.delayed(const Duration(seconds: 1));

      // Add product to list
      _products.add(product);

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

  // Update product (for store owners)
  Future<bool> updateProduct(ProductModel product) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate network delay
      await Future.delayed(const Duration(seconds: 1));

      // Find index of product
      final index = _products.indexWhere((p) => p.id == product.id);
      
      if (index >= 0) {
        _products[index] = product;
        
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        throw Exception('Product not found');
      }
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Delete product (for store owners)
  Future<bool> deleteProduct(String productId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate network delay
      await Future.delayed(const Duration(seconds: 1));

      // Remove product from list
      _products.removeWhere((product) => product.id == productId);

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

  // Add new deal (for store owners)
  Future<bool> addDeal(DealModel deal) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate network delay
      await Future.delayed(const Duration(seconds: 1));

      // Add deal to list
      _deals.add(deal);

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

  // Update deal (for store owners)
  Future<bool> updateDeal(DealModel deal) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate network delay
      await Future.delayed(const Duration(seconds: 1));

      // Find index of deal
      final index = _deals.indexWhere((d) => d.id == deal.id);
      
      if (index >= 0) {
        _deals[index] = deal;
        
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        throw Exception('Deal not found');
      }
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Delete deal (for store owners)
  Future<bool> deleteDeal(String dealId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate network delay
      await Future.delayed(const Duration(seconds: 1));

      // Remove deal from list
      _deals.removeWhere((deal) => deal.id == dealId);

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

  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }
}