import 'package:flutter/material.dart';
import 'package:mall_connect/constants/routes.dart';
import 'package:mall_connect/constants/strings.dart';
import 'package:mall_connect/constants/theme.dart';
import 'package:mall_connect/models/deal_model.dart';
import 'package:mall_connect/models/store_model.dart';
import 'package:mall_connect/services/mock_data_service.dart';
import 'package:mall_connect/utils/navigation_helper.dart';
import 'package:mall_connect/widgets/custom_app_bar.dart';
import 'package:mall_connect/widgets/deal_card.dart';
import 'package:mall_connect/widgets/loading_widget.dart';
import 'package:mall_connect/widgets/store_card.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> with SingleTickerProviderStateMixin {
  final MockDataService _mockDataService = MockDataService();
  bool _isLoading = true;
  List<StoreModel> _favoriteStores = [];
  List<DealModel> _favoriteDeals = [];
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadData();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 800));
    
    // For demo purposes, we'll just select some random stores and deals as favorites
    // In a real app, this would come from user data
    setState(() {
      _favoriteStores = _mockDataService.getFeaturedStores().take(2).toList();
      _favoriteDeals = _mockDataService.getHotDeals().take(2).toList();
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: AppStrings.favorites,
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
        Container(
          color: Theme.of(context).cardColor,
          child: TabBar(
            controller: _tabController,
            labelColor: AppColors.primary,
            unselectedLabelColor: AppColors.textSecondary,
            indicatorColor: AppColors.primary,
            tabs: const [
              Tab(text: 'Stores'),
              Tab(text: 'Deals'),
            ],
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildStoresList(),
              _buildDealsList(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStoresList() {
    return RefreshIndicator(
      onRefresh: _loadData,
      child: _favoriteStores.isEmpty
          ? _buildEmptyState(
              icon: Icons.store_outlined,
              message: 'No favorite stores yet',
              actionLabel: 'Explore Stores',
              action: () {
                // Navigate to stores tab
              },
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _favoriteStores.length,
              itemBuilder: (context, index) {
                final store = _favoriteStores[index];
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

  Widget _buildDealsList() {
    return RefreshIndicator(
      onRefresh: _loadData,
      child: _favoriteDeals.isEmpty
          ? _buildEmptyState(
              icon: Icons.local_offer_outlined,
              message: 'No favorite deals yet',
              actionLabel: 'Explore Deals',
              action: () {
                // Navigate to deals tab
              },
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _favoriteDeals.length,
              itemBuilder: (context, index) {
                final deal = _favoriteDeals[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: DealCard(
                    deal: deal,
                    onTap: () => _navigateToDealDetails(deal),
                    isHorizontal: true,
                  ),
                );
              },
            ),
    );
  }

  Widget _buildEmptyState({
    required IconData icon,
    required String message,
    required String actionLabel,
    required VoidCallback action,
  }) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 64,
            color: AppColors.textSecondary,
          ),
          const SizedBox(height: 16),
          Text(
            message,
            style: const TextStyle(
              fontSize: 16,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: action,
            child: Text(actionLabel),
          ),
        ],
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

  void _navigateToDealDetails(DealModel deal) {
    NavigationHelper.pushRouteWithData(
      context,
      AppRoutes.dealDetails,
      deal,
    );
  }
  
  Widget _buildBottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: 3, // Favorites tab
      onTap: (index) {
        if (index == 3) {
          // Already on Favorites tab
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
          case 2:
            route = AppRoutes.stores;
            break;
          case 4:
            route = AppRoutes.profile;
            break;
          default:
            route = AppRoutes.favorites;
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