import 'package:flutter/material.dart';
import 'package:mall_connect/constants/routes.dart';
import 'package:mall_connect/constants/strings.dart';
import 'package:mall_connect/constants/theme.dart';
import 'package:mall_connect/models/deal_model.dart';
import 'package:mall_connect/services/mock_data_service.dart';
import 'package:mall_connect/utils/navigation_helper.dart';
import 'package:mall_connect/widgets/custom_app_bar.dart';
import 'package:mall_connect/widgets/deal_card.dart';
import 'package:mall_connect/widgets/loading_widget.dart';

class DealsScreen extends StatefulWidget {
  const DealsScreen({super.key});

  @override
  State<DealsScreen> createState() => _DealsScreenState();
}

class _DealsScreenState extends State<DealsScreen> with SingleTickerProviderStateMixin {
  final MockDataService _mockDataService = MockDataService();
  bool _isLoading = true;
  List<DealModel> _activeDeals = [];
  List<DealModel> _upcomingDeals = [];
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
    
    setState(() {
      _activeDeals = _mockDataService.getActiveDeals();
      _upcomingDeals = _mockDataService.getUpcomingDeals();
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const SearchAppBar(
        title: AppStrings.deals,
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
        Container(
          color: Theme.of(context).cardColor,
          child: TabBar(
            controller: _tabController,
            labelColor: AppColors.primary,
            unselectedLabelColor: AppColors.textSecondary,
            indicatorColor: AppColors.primary,
            tabs: const [
              Tab(text: 'Active'),
              Tab(text: 'Upcoming'),
            ],
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildDealsList(_activeDeals, 'No active deals available'),
              _buildDealsList(_upcomingDeals, 'No upcoming deals available'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDealsList(List<DealModel> deals, String emptyMessage) {
    return RefreshIndicator(
      onRefresh: _loadData,
      child: deals.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.local_offer_outlined,
                    size: 64,
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    emptyMessage,
                    style: const TextStyle(
                      fontSize: 16,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: deals.length,
              itemBuilder: (context, index) {
                final deal = deals[index];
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

  void _navigateToDealDetails(DealModel deal) {
    NavigationHelper.pushRouteWithData(
      context,
      AppRoutes.dealDetails,
      deal,
    );
  }

  static void _handleSearch(String query) {
    // Implement search functionality
  }
  
  Widget _buildBottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: 1, // Deals tab
      onTap: (index) {
        if (index == 1) {
          // Already on Deals tab
          return;
        }
        
        String route;
        switch (index) {
          case 0:
            route = AppRoutes.customerHome;
            break;
          case 2:
            route = AppRoutes.stores;
            break;
          case 3:
            route = AppRoutes.favorites;
            break;
          case 4:
            route = AppRoutes.profile;
            break;
          default:
            route = AppRoutes.deals;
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