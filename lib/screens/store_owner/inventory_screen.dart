import 'package:flutter/material.dart';
import 'package:mall_connect/constants/routes.dart';
import 'package:mall_connect/constants/strings.dart';
import 'package:mall_connect/constants/theme.dart';
import 'package:mall_connect/models/product_model.dart';
import 'package:mall_connect/models/store_model.dart';
import 'package:mall_connect/services/mock_data_service.dart';
import 'package:mall_connect/widgets/custom_app_bar.dart';
import 'package:mall_connect/widgets/custom_button.dart';
import 'package:mall_connect/widgets/custom_input_field.dart';
import 'package:mall_connect/widgets/loading_widget.dart';
import 'package:mall_connect/widgets/product_card.dart';
import 'package:mall_connect/utils/navigation_helper.dart';

class InventoryScreen extends StatefulWidget {
  const InventoryScreen({super.key});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  final MockDataService _mockDataService = MockDataService();
  bool _isLoading = true;
  StoreModel? _store;
  List<ProductModel> _products = [];
  List<ProductModel> _filteredProducts = [];
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'All';
  List<String> _categories = [];
  int _currentIndex = 1; // Inventory tab index

  @override
  void initState() {
    super.initState();
    _loadData();
    _searchController.addListener(_filterProducts);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 800));
    
    setState(() {
      // Use the first store for demo
      _store = _mockDataService.stores.first;
      
      if (_store != null) {
        _products = _mockDataService.getProductsByStore(_store!.id);
        _filteredProducts = List.from(_products);
        
        // Extract unique categories
        final categorySet = <String>{};
        for (final product in _products) {
          categorySet.add(product.category);
        }
        _categories = ['All', ...categorySet.toList()];
      }
      
      _isLoading = false;
    });
  }

  void _filterProducts() {
    if (_products.isEmpty) return;
    
    final query = _searchController.text.toLowerCase();
    
    setState(() {
      _filteredProducts = _products.where((product) {
        final matchesQuery = product.name.toLowerCase().contains(query) ||
            product.description.toLowerCase().contains(query);
        
        final matchesCategory = _selectedCategory == 'All' ||
            product.category == _selectedCategory;
        
        return matchesQuery && matchesCategory;
      }).toList();
    });
  }

  void _selectCategory(String category) {
    setState(() {
      _selectedCategory = category;
    });
    _filterProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: AppStrings.inventory,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              // Show filter dialog
              _showFilterDialog();
            },
          ),
        ],
      ),
      body: _isLoading
          ? const LoadingWidget(message: AppStrings.loading)
          : _buildContent(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, AppRoutes.addProduct);
        },
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildContent() {
    return Column(
      children: [
        // Search bar
        Padding(
          padding: const EdgeInsets.all(16),
          child: CustomInputField(
            label: '',
            hint: AppStrings.search,
            controller: _searchController,
            prefixIcon: Icons.search,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
          ),
        ),
        
        // Category filter
        SizedBox(
          height: 48,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _categories.length,
            itemBuilder: (context, index) {
              final category = _categories[index];
              final isSelected = category == _selectedCategory;
              
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: FilterChip(
                  label: Text(category),
                  selected: isSelected,
                  onSelected: (selected) {
                    _selectCategory(category);
                  },
                  backgroundColor: AppColors.background,
                  selectedColor: AppColors.primary.withOpacity(0.2),
                  checkmarkColor: AppColors.primary,
                  labelStyle: TextStyle(
                    color: isSelected
                        ? AppColors.primary
                        : AppColors.textPrimary,
                    fontWeight: isSelected
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                ),
              );
            },
          ),
        ),
        
        // Product list
        Expanded(
          child: _filteredProducts.isEmpty
              ? const EmptyPlaceholder(
                  message: 'No products found',
                  icon: Icons.inventory_2_outlined,
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _filteredProducts.length,
                  itemBuilder: (context, index) {
                    final product = _filteredProducts[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: ProductCard(
                        product: product,
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.editProduct,
                            arguments: product,
                          );
                        },
                        isHorizontal: true,
                        isEditable: true,
                        onEdit: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.editProduct,
                            arguments: product,
                          );
                        },
                        onDelete: () {
                          _showDeleteConfirmation(product);
                        },
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Filter Products'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // TODO: Add more filter options
              const Text(
                'More filter options will be available soon.',
                style: TextStyle(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text(AppStrings.cancel),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                // Apply filters
              },
              child: const Text(AppStrings.apply),
            ),
          ],
        );
      },
    );
  }

  void _showDeleteConfirmation(ProductModel product) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Delete Product'),
          content: Text(
            'Are you sure you want to delete "${product.name}"? This action cannot be undone.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text(AppStrings.cancel),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                // Delete product (mock)
                setState(() {
                  _products.remove(product);
                  _filteredProducts.remove(product);
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${product.name} has been deleted'),
                    duration: const Duration(seconds: 2),
                  ),
                );
              },
              style: TextButton.styleFrom(
                foregroundColor: AppColors.error,
              ),
              child: const Text(AppStrings.delete),
            ),
          ],
        );
      },
    );
  }

  Widget _buildBottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      onTap: (index) {
        if (index == _currentIndex) {
          return; // Already on this tab
        }
        
        // Handle navigation for main tabs
        if (index == 0) {
          NavigationHelper.navigateToReplacement(context, AppRoutes.storeOwnerHome);
        } else if (index == 2) {
          NavigationHelper.navigateToReplacement(context, AppRoutes.manageDeals);
        } else if (index == 3) {
          NavigationHelper.navigateToReplacement(context, AppRoutes.analytics);
        } else if (index == 4) {
          NavigationHelper.navigateToReplacement(context, AppRoutes.profile);
        }
      },
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.textSecondary,
      selectedFontSize: 12,
      unselectedFontSize: 12,
      elevation: 8,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.dashboard_outlined),
          activeIcon: Icon(Icons.dashboard),
          label: AppStrings.dashboard,
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.inventory_2_outlined),
          activeIcon: Icon(Icons.inventory_2),
          label: AppStrings.inventory,
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.local_offer_outlined),
          activeIcon: Icon(Icons.local_offer),
          label: AppStrings.manageDeals,
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.bar_chart_outlined),
          activeIcon: Icon(Icons.bar_chart),
          label: AppStrings.analytics,
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          activeIcon: Icon(Icons.person),
          label: AppStrings.profile,
        ),
      ],
    );
  }
}