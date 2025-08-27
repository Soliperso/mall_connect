import 'package:flutter/material.dart';
import 'package:mall_connect/constants/routes.dart';
import 'package:mall_connect/constants/strings.dart';
import 'package:mall_connect/constants/theme.dart';
import 'package:mall_connect/models/deal_model.dart';
import 'package:mall_connect/models/product_model.dart';
import 'package:mall_connect/models/store_model.dart';
import 'package:mall_connect/services/mock_data_service.dart';
import 'package:mall_connect/utils/navigation_helper.dart';
import 'package:mall_connect/widgets/custom_app_bar.dart';
import 'package:mall_connect/widgets/custom_button.dart';
import 'package:mall_connect/widgets/deal_card.dart';
import 'package:mall_connect/widgets/loading_widget.dart';
import 'package:mall_connect/widgets/product_card.dart';
import 'package:mall_connect/widgets/responsive_builder.dart';

class StoreOwnerHomeScreen extends StatefulWidget {
  const StoreOwnerHomeScreen({super.key});

  @override
  State<StoreOwnerHomeScreen> createState() => _StoreOwnerHomeScreenState();
}

class _StoreOwnerHomeScreenState extends State<StoreOwnerHomeScreen> {
  final MockDataService _mockDataService = MockDataService();
  bool _isLoading = true;
  StoreModel? _store;
  List<ProductModel> _recentProducts = [];
  List<DealModel> _activeDeals = [];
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
      // Use the first store for demo purposes
      _store = _mockDataService.stores.first;
      
      if (_store != null) {
        _recentProducts = _mockDataService.getProductsByStore(_store!.id)
            .take(5).toList();
        _activeDeals = _mockDataService.getDealsByStore(_store!.id)
            .where((deal) => deal.status == DealStatus.active)
            .toList();
      }
      
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: AppStrings.dashboard,
        showBackButton: false,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.notifications_outlined),
          ),
        ],
      ),
      body: _isLoading
          ? const LoadingWidget(message: AppStrings.loading)
          : _buildContent(),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildContent() {
    if (_store == null) {
      return const Center(
        child: Text('No store data available'),
      );
    }

    return ResponsiveBuilder(
      builder: (context, deviceType) {
        return RefreshIndicator(
          onRefresh: _loadData,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Store Info Card
                  _buildStoreInfoCard(),
                  const SizedBox(height: 24),

                  // Quick Actions
                  const Text(
                    'Quick Actions',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildQuickActions(),
                  const SizedBox(height: 24),

                  // Active Deals
                  _buildSectionHeader(
                    title: 'Active Deals',
                    onViewAll: () {
                      NavigationHelper.navigateTo(context, AppRoutes.manageDeals);
                    },
                  ),
                  const SizedBox(height: 8),
                  _activeDeals.isEmpty
                      ? _buildEmptySection(
                          message: 'No active deals',
                          icon: Icons.local_offer_outlined,
                          buttonText: 'Create Deal',
                          onButtonPressed: () {
                            NavigationHelper.navigateTo(context, AppRoutes.addDeal);
                          },
                        )
                      : SizedBox(
                          height: 240,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: _activeDeals.length,
                            itemBuilder: (context, index) {
                              final deal = _activeDeals[index];
                              return SizedBox(
                                width: 220,
                                child: Padding(
                                  padding: const EdgeInsets.only(right: 16),
                                  child: DealCard(
                                    deal: deal,
                                    onTap: () {},
                                    showStoreName: false,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                  const SizedBox(height: 24),

                  // Recent Products
                  _buildSectionHeader(
                    title: 'Recent Products',
                    onViewAll: () {
                      NavigationHelper.navigateTo(context, AppRoutes.inventory);
                    },
                  ),
                  const SizedBox(height: 8),
                  _recentProducts.isEmpty
                      ? _buildEmptySection(
                          message: 'No products added yet',
                          icon: Icons.inventory_2_outlined,
                          buttonText: 'Add Product',
                          onButtonPressed: () {
                            NavigationHelper.navigateTo(context, AppRoutes.addProduct);
                          },
                        )
                      : ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: _recentProducts.length,
                          itemBuilder: (context, index) {
                            final product = _recentProducts[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: ProductCard(
                                product: product,
                                onTap: () {},
                                isHorizontal: true,
                                isEditable: true,
                                onEdit: () {
                                  NavigationHelper.navigateToWithData(
                                    context,
                                    AppRoutes.editProduct,
                                    product,
                                  );
                                },
                                onDelete: () {
                                  // Show delete confirmation
                                },
                              ),
                            );
                          },
                        ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildStoreInfoCard() {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundImage: NetworkImage(_store!.logoUrl),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _store!.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        _store!.category,
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.edit_outlined),
                  onPressed: () {
                    // Edit store profile
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStoreMetric(
                  title: 'Products',
                  value: _recentProducts.length.toString(),
                  icon: Icons.inventory_2_outlined,
                ),
                _buildStoreMetric(
                  title: 'Active Deals',
                  value: _activeDeals.length.toString(),
                  icon: Icons.local_offer_outlined,
                ),
                _buildStoreMetric(
                  title: 'Views',
                  value: '157',
                  icon: Icons.visibility_outlined,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStoreMetric({
    required String title,
    required String value,
    required IconData icon,
  }) {
    return Column(
      children: [
        Icon(icon, color: AppColors.primary),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          title,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildQuickActions() {
    return Row(
      children: [
        Expanded(
          child: _buildActionButton(
            title: 'Add Product',
            icon: Icons.add_box_outlined,
            onTap: () {
              NavigationHelper.navigateTo(context, AppRoutes.addProduct);
            },
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildActionButton(
            title: 'Create Deal',
            icon: Icons.local_offer_outlined,
            onTap: () {
              NavigationHelper.navigateTo(context, AppRoutes.addDeal);
            },
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildActionButton(
            title: 'Analytics',
            icon: Icons.bar_chart_outlined,
            onTap: () {
              NavigationHelper.navigateTo(context, AppRoutes.analytics);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(icon, color: AppColors.primary, size: 28),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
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

  Widget _buildEmptySection({
    required String message,
    required IconData icon,
    required String buttonText,
    required VoidCallback onButtonPressed,
  }) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 48,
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
          CustomButton(
            text: buttonText,
            onPressed: onButtonPressed,
            type: ButtonType.primary,
            icon: Icons.add,
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      onTap: (index) {
        setState(() {
          _currentIndex = index;
        });
        
        // Handle navigation for main tabs
        if (index == 1) {
          NavigationHelper.navigateTo(context, AppRoutes.inventory);
        } else if (index == 2) {
          NavigationHelper.navigateTo(context, AppRoutes.manageDeals);
        } else if (index == 3) {
          NavigationHelper.navigateTo(context, AppRoutes.analytics);
        } else if (index == 4) {
          NavigationHelper.navigateTo(context, AppRoutes.profile);
        }
      },
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.textSecondary,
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