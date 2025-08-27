import 'package:flutter/material.dart';
import 'package:mall_connect/constants/routes.dart';
import 'package:mall_connect/constants/strings.dart';
import 'package:mall_connect/constants/theme.dart';
import 'package:mall_connect/models/deal_model.dart';
import 'package:mall_connect/models/store_model.dart';
import 'package:mall_connect/services/mock_data_service.dart';
import 'package:mall_connect/widgets/custom_app_bar.dart';
import 'package:mall_connect/widgets/custom_button.dart';
import 'package:mall_connect/widgets/deal_card.dart';
import 'package:mall_connect/widgets/loading_widget.dart';
import 'package:mall_connect/utils/navigation_helper.dart';

class ManageDealsScreen extends StatefulWidget {
  const ManageDealsScreen({super.key});

  @override
  State<ManageDealsScreen> createState() => _ManageDealsScreenState();
}

class _ManageDealsScreenState extends State<ManageDealsScreen> with SingleTickerProviderStateMixin {
  final MockDataService _mockDataService = MockDataService();
  late TabController _tabController;
  bool _isLoading = true;
  StoreModel? _store;
  List<DealModel> _activeDeals = [];
  List<DealModel> _upcomingDeals = [];
  List<DealModel> _expiredDeals = [];
  int _currentIndex = 2; // Manage Deals tab index

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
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
      // Use the first store for demo
      _store = _mockDataService.stores.first;
      
      if (_store != null) {
        final deals = _mockDataService.getDealsByStore(_store!.id);
        
        _activeDeals = deals.where((deal) => 
          deal.status == DealStatus.active).toList();
        
        _upcomingDeals = deals.where((deal) => 
          deal.status == DealStatus.upcoming).toList();
        
        _expiredDeals = deals.where((deal) => 
          deal.status == DealStatus.expired).toList();
      }
      
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: AppStrings.manageDeals,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Active'),
            Tab(text: 'Upcoming'),
            Tab(text: 'Expired'),
          ],
          indicatorColor: AppColors.primary,
          labelColor: AppColors.primary,
          unselectedLabelColor: AppColors.textSecondary,
        ),
      ),
      body: _isLoading
          ? const LoadingWidget(message: AppStrings.loading)
          : TabBarView(
              controller: _tabController,
              children: [
                _buildDealsList(_activeDeals, 'No active deals'),
                _buildDealsList(_upcomingDeals, 'No upcoming deals'),
                _buildDealsList(_expiredDeals, 'No expired deals'),
              ],
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, AppRoutes.addDeal);
        },
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildDealsList(List<DealModel> deals, String emptyMessage) {
    if (deals.isEmpty) {
      return Center(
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
            const SizedBox(height: 24),
            CustomButton(
              text: AppStrings.createDeal,
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.addDeal);
              },
              icon: Icons.add,
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _loadData,
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: deals.length,
        itemBuilder: (context, index) {
          final deal = deals[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: _buildDealCard(deal),
          );
        },
      ),
    );
  }

  Widget _buildDealCard(DealModel deal) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          // Deal card
          DealCard(
            deal: deal,
            onTap: () {
              // View deal details
            },
            isHorizontal: true,
            showStoreName: false,
          ),
          
          // Action buttons
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Row(
              children: [
                if (deal.status == DealStatus.active || 
                    deal.status == DealStatus.upcoming) ...[
                  Expanded(
                    child: CustomButton(
                      text: 'Edit',
                      onPressed: () {
                        // Edit deal
                      },
                      type: ButtonType.outlined,
                      icon: Icons.edit_outlined,
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
                
                if (deal.status == DealStatus.active) ...[
                  Expanded(
                    child: CustomButton(
                      text: 'End',
                      onPressed: () {
                        _showEndDealConfirmation(deal);
                      },
                      type: ButtonType.outlined,
                      icon: Icons.stop_circle_outlined,
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
                
                Expanded(
                  child: CustomButton(
                    text: 'Delete',
                    onPressed: () {
                      _showDeleteConfirmation(deal);
                    },
                    type: ButtonType.outlined,
                    icon: Icons.delete_outline,
                    backgroundColor: Colors.white,
                    textColor: AppColors.error,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showEndDealConfirmation(DealModel deal) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('End Deal'),
          content: Text(
            'Are you sure you want to end "${deal.title}" now? This will mark it as expired.',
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
                // End deal (mock)
                setState(() {
                  _activeDeals.remove(deal);
                  
                  // Create a new expired deal
                  final expiredDeal = deal.copyWith(
                    status: DealStatus.expired,
                    endDate: DateTime.now(),
                    updatedAt: DateTime.now(),
                  );
                  
                  _expiredDeals.add(expiredDeal);
                });
                
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Deal ended successfully'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              child: const Text('End Deal'),
            ),
          ],
        );
      },
    );
  }

  void _showDeleteConfirmation(DealModel deal) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Delete Deal'),
          content: Text(
            'Are you sure you want to delete "${deal.title}"? This action cannot be undone.',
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
                // Delete deal (mock)
                setState(() {
                  _activeDeals.remove(deal);
                  _upcomingDeals.remove(deal);
                  _expiredDeals.remove(deal);
                });
                
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Deal deleted successfully'),
                    duration: Duration(seconds: 2),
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
        } else if (index == 1) {
          NavigationHelper.navigateToReplacement(context, AppRoutes.inventory);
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