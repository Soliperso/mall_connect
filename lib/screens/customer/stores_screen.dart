import 'package:flutter/material.dart';
import 'package:mall_connect/constants/routes.dart';
import 'package:mall_connect/constants/strings.dart';
import 'package:mall_connect/constants/theme.dart';
import 'package:mall_connect/models/store_model.dart';
import 'package:mall_connect/services/mock_data_service.dart';
import 'package:mall_connect/utils/navigation_helper.dart';
import 'package:mall_connect/widgets/custom_app_bar.dart';
import 'package:mall_connect/widgets/loading_widget.dart';
import 'package:mall_connect/widgets/store_card.dart';

class StoresScreen extends StatefulWidget {
  final String? selectedCategory;
  
  const StoresScreen({super.key, this.selectedCategory});

  @override
  State<StoresScreen> createState() => _StoresScreenState();
}

class _StoresScreenState extends State<StoresScreen> {
  final MockDataService _mockDataService = MockDataService();
  bool _isLoading = true;
  List<StoreModel> _stores = [];
  String _selectedCategory = 'All';
  final List<String> _categories = ['All', 'Fashion', 'Electronics', 'Home', 'Sports', 'Books', 'Food'];

  @override
  void initState() {
    super.initState();
    
    // Set the selected category if provided
    if (widget.selectedCategory != null && _categories.contains(widget.selectedCategory)) {
      _selectedCategory = widget.selectedCategory!;
    }
    
    _loadData();
  }

  Future<void> _loadData() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 800));
    
    setState(() {
      _stores = _mockDataService.stores;
      _isLoading = false;
    });
  }

  List<StoreModel> get _filteredStores {
    if (_selectedCategory == 'All') {
      return _stores;
    }
    return _stores.where((store) => store.category == _selectedCategory).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const SearchAppBar(
        title: AppStrings.stores,
        onSearch: _handleSearch,
      ),
      body: _isLoading
          ? const LoadingWidget(message: AppStrings.loading)
          : _buildContent(),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildContent() {
    return Column(
      children: [
        _buildCategoryFilter(),
        Expanded(
          child: _buildStoresList(),
        ),
      ],
    );
  }

  Widget _buildCategoryFilter() {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemBuilder: (context, index) {
          final category = _categories[index];
          final isSelected = _selectedCategory == category;
          
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(category),
              selected: isSelected,
              onSelected: (selected) {
                if (selected) {
                  setState(() {
                    _selectedCategory = category;
                  });
                }
              },
              backgroundColor: Theme.of(context).brightness == Brightness.light 
                ? Colors.grey.shade200 
                : Colors.grey.shade800,
              selectedColor: AppColors.primary.withOpacity(0.2),
              labelStyle: TextStyle(
                color: isSelected ? AppColors.primary : AppColors.textSecondary,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildStoresList() {
    return RefreshIndicator(
      onRefresh: _loadData,
      child: _filteredStores.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.store_outlined,
                    size: 64,
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'No stores found',
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  if (_selectedCategory != 'All') ...[
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          _selectedCategory = 'All';
                        });
                      },
                      child: const Text('Show all stores'),
                    ),
                  ],
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _filteredStores.length,
              itemBuilder: (context, index) {
                final store = _filteredStores[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: StoreCard(
                    store: store,
                    onTap: () => _navigateToStoreDetails(store),
                    isHorizontal: true,
                  ),
                );
              },
            ),
    );
  }

  void _navigateToStoreDetails(StoreModel store) {
    NavigationHelper.pushRouteWithData(
      context,
      AppRoutes.storeDetails,
      store,
    );
  }

  static void _handleSearch(String query) {
    // Implement search functionality
  }
  
  Widget _buildBottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: 2, // Stores tab
      onTap: (index) {
        if (index == 2) {
          // Already on Stores tab
          return;
        }
        
        String route;
        switch (index) {
          case 0:
            route = AppRoutes.customerHome;
            break;
          case 1:
            route = AppRoutes.deals;
            break;
          case 3:
            route = AppRoutes.favorites;
            break;
          case 4:
            route = AppRoutes.profile;
            break;
          default:
            route = AppRoutes.stores;
        }
        
        NavigationHelper.navigateToReplacement(context, route);
      },
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.textSecondary,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.explore_outlined),
          activeIcon: Icon(Icons.explore),
          label: AppStrings.explore,
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.local_offer_outlined),
          activeIcon: Icon(Icons.local_offer),
          label: AppStrings.deals,
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.store_outlined),
          activeIcon: Icon(Icons.store),
          label: AppStrings.stores,
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.favorite_outline),
          activeIcon: Icon(Icons.favorite),
          label: AppStrings.favorites,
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