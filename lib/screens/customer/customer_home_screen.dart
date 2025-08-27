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
import 'package:mall_connect/widgets/responsive_builder.dart';
import 'package:mall_connect/widgets/store_card.dart';
import 'package:mall_connect/widgets/skeleton_widgets.dart';

class CustomerHomeScreen extends StatefulWidget {
  const CustomerHomeScreen({super.key});

  @override
  State<CustomerHomeScreen> createState() => _CustomerHomeScreenState();
}

class _CustomerHomeScreenState extends State<CustomerHomeScreen> {
  final MockDataService _mockDataService = MockDataService();
  bool _isLoading = true;
  List<DealModel> _hotDeals = [];
  List<StoreModel> _featuredStores = [];
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 800));
    
    setState(() {
      _hotDeals = _mockDataService.getHotDeals();
      _featuredStores = _mockDataService.getFeaturedStores();
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const SearchAppBar(
        title: AppStrings.appName,
        onSearch: _handleSearch,
        showBackButton: false,
      ),
      body: _isLoading
          ? _buildSkeletonLoading()
          : _buildContent(),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildContent() {
    return ResponsiveBuilder(
      builder: (context, deviceType) {
        return RefreshIndicator(
          onRefresh: _loadData,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Hot Deals Section
                  _buildSectionHeader(
                    title: AppStrings.hotDeals,
                    onViewAll: () {
                      NavigationHelper.navigateTo(context, AppRoutes.deals);
                    },
                  ),
                  const SizedBox(height: 8),
                  _hotDeals.isEmpty
                      ? const EmptyPlaceholder(
                          message: 'No Hot Deals Available',
                          subtitle: 'Check back soon for amazing discounts and limited-time offers!',
                          icon: Icons.local_offer_outlined,
                        )
                      : SizedBox(
                          height: 260,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            padding: const EdgeInsets.only(left: 4),
                            itemCount: _hotDeals.length,
                            itemBuilder: (context, index) {
                              final deal = _hotDeals[index];
                              return SizedBox(
                                width: 240,
                                child: Padding(
                                  padding: const EdgeInsets.only(right: 16),
                                  child: DealCard(
                                    deal: deal,
                                    onTap: () => _navigateToDealDetails(deal),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                  const SizedBox(height: 24),

                  // Categories Section
                  _buildSectionHeader(
                    title: AppStrings.categories,
                    onViewAll: () {
                      NavigationHelper.navigateTo(context, AppRoutes.stores);
                    },
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 110,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _buildCategoryItem('Fashion', Icons.checkroom, Colors.pink),
                        _buildCategoryItem('Electronics', Icons.smartphone, Colors.blue),
                        _buildCategoryItem('Home', Icons.house, Colors.green),
                        _buildCategoryItem('Sports', Icons.fitness_center, Colors.orange),
                        _buildCategoryItem('Books', Icons.menu_book, Colors.purple),
                        _buildCategoryItem('Food', Icons.restaurant, Colors.red),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Featured Stores Section
                  _buildSectionHeader(
                    title: AppStrings.featuredStores,
                    onViewAll: () {
                      NavigationHelper.navigateTo(context, AppRoutes.stores);
                    },
                  ),
                  const SizedBox(height: 8),
                  _featuredStores.isEmpty
                      ? const EmptyPlaceholder(
                          message: 'No Featured Stores',
                          subtitle: 'Discover great stores and their exclusive offers coming soon!',
                          icon: Icons.store_outlined,
                        )
                      : SizedBox(
                          height: 280,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            padding: const EdgeInsets.only(left: 4),
                            itemCount: _featuredStores.length,
                            itemBuilder: (context, index) {
                              final store = _featuredStores[index];
                              return SizedBox(
                                width: 220,
                                child: Padding(
                                  padding: const EdgeInsets.only(right: 16),
                                  child: StoreCard(
                                    store: store,
                                    onTap: () => _navigateToStoreDetails(store),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSectionHeader({
    required String title,
    required VoidCallback onViewAll,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        TextButton(
          onPressed: onViewAll,
          child: const Text(AppStrings.viewAll),
        ),
      ],
    );
  }

  Widget _buildCategoryItem(String title, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: InkWell(
        onTap: () {
          // Navigate to stores screen with category filter
          NavigationHelper.navigateToWithData(context, AppRoutes.stores, {'category': title});
        },
        borderRadius: BorderRadius.circular(16),
        child: SizedBox(
          width: 80,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      color.withOpacity(0.15),
                      color.withOpacity(0.1),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: color.withOpacity(0.08),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Icon(
                  icon,
                  color: Colors.white,
                  size: 28,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSkeletonLoading() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hot Deals Skeleton Section
            _buildSectionHeader(
              title: AppStrings.hotDeals,
              onViewAll: () {},
            ),
            const SizedBox(height: 8),
            const SkeletonListView(
              height: 320,
              skeletonItem: SkeletonDealCard(),
              itemCount: 3,
            ),
            const SizedBox(height: 24),
            
            // Categories Skeleton Section
            _buildSectionHeader(
              title: AppStrings.categories,
              onViewAll: () {},
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 110,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 6,
                itemBuilder: (context, index) => Container(
                  width: 80,
                  margin: const EdgeInsets.only(right: 8),
                  child: Column(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        height: 12,
                        width: 50,
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            
            // Featured Stores Skeleton Section
            _buildSectionHeader(
              title: AppStrings.featuredStores,
              onViewAll: () {},
            ),
            const SizedBox(height: 8),
            const SkeletonListView(
              height: 280,
              skeletonItem: SkeletonStoreCard(),
              itemCount: 3,
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      onTap: (index) {
        if (index == _currentIndex) {
          // Already on this tab
          return;
        }
        
        if (index == 0) {
          // Already on Home/Explore tab
          setState(() {
            _currentIndex = index;
          });
        } else {
          // Navigate to other screens
          String route;
          switch (index) {
            case 1:
              route = AppRoutes.deals;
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
              route = AppRoutes.customerHome;
          }
          
          NavigationHelper.navigateToReplacement(context, route);
          // Reset index to 0 (Explore) when returning from other screens
          setState(() {
            _currentIndex = 0;
          });
        }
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

  void _navigateToDealDetails(DealModel deal) {
    NavigationHelper.pushRouteWithData(
      context,
      AppRoutes.dealDetails,
      deal,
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
}