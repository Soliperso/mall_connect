import 'package:flutter/material.dart';
import 'package:mall_connect/constants/theme.dart';
import 'package:mall_connect/models/store_model.dart';
import 'package:mall_connect/services/mock_data_service.dart';
import 'package:mall_connect/widgets/custom_app_bar.dart';
import 'package:mall_connect/widgets/loading_widget.dart';
import 'package:mall_connect/widgets/responsive_builder.dart';
import 'package:mall_connect/utils/navigation_helper.dart';
import 'package:mall_connect/constants/routes.dart';
import 'package:mall_connect/constants/strings.dart';
import 'dart:math';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  final MockDataService _mockDataService = MockDataService();
  bool _isLoading = true;
  StoreModel? _store;
  String _selectedTimeFrame = 'Week';
  final List<String> _timeFrames = ['Day', 'Week', 'Month', 'Year'];
  int _currentIndex = 3; // Analytics tab index
  
  // Mock analytics data
  late Map<String, dynamic> _analyticsData;
  
  @override
  void initState() {
    super.initState();
    _loadData();
  }
  
  Future<void> _loadData() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 800));
    
    setState(() {
      // Use the first store for demo
      _store = _mockDataService.stores.first;
      
      // Generate mock analytics data
      _generateMockAnalytics();
      
      _isLoading = false;
    });
  }
  
  void _generateMockAnalytics() {
    final random = Random();
    
    _analyticsData = {
      'views': {
        'total': 1254,
        'change': 12.5,
        'data': List.generate(7, (i) => random.nextInt(50) + 50),
      },
      'clicks': {
        'total': 543,
        'change': 8.3,
        'data': List.generate(7, (i) => random.nextInt(25) + 25),
      },
      'saves': {
        'total': 187,
        'change': -2.1,
        'data': List.generate(7, (i) => random.nextInt(10) + 5),
      },
      'conversions': {
        'total': 89,
        'change': 15.7,
        'data': List.generate(7, (i) => random.nextInt(5) + 1),
      },
      'topProducts': [
        {'name': 'Summer Dress', 'views': 230, 'sales': 15},
        {'name': 'Slim Fit Jeans', 'views': 185, 'sales': 12},
        {'name': 'Leather Jacket', 'views': 142, 'sales': 8},
      ],
      'topDeals': [
        {'name': 'Summer Collection 30% Off', 'views': 342, 'saves': 78},
        {'name': 'Weekend Flash Sale', 'views': 215, 'saves': 45},
      ],
    };
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Analytics',
      ),
      body: _isLoading
          ? const LoadingWidget(message: 'Loading analytics...')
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
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Time frame selector
                _buildTimeFrameSelector(),
                const SizedBox(height: 24),
                
                // Overview metrics
                const Text(
                  'Overview',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                
                // Metrics grid
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: deviceType == DeviceType.mobile ? 2 : 4,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.2,
                  children: [
                    _buildMetricCard(
                      'Store Views',
                      _analyticsData['views']['total'],
                      _analyticsData['views']['change'],
                      Icons.visibility_outlined,
                      AppColors.primary,
                    ),
                    _buildMetricCard(
                      'Deal Clicks',
                      _analyticsData['clicks']['total'],
                      _analyticsData['clicks']['change'],
                      Icons.touch_app_outlined,
                      Colors.orange,
                    ),
                    _buildMetricCard(
                      'Saved Deals',
                      _analyticsData['saves']['total'],
                      _analyticsData['saves']['change'],
                      Icons.bookmark_outline,
                      Colors.purple,
                    ),
                    _buildMetricCard(
                      'Conversions',
                      _analyticsData['conversions']['total'],
                      _analyticsData['conversions']['change'],
                      Icons.shopping_bag_outlined,
                      Colors.green,
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                
                // Traffic chart
                const Text(
                  'Traffic Analysis',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                _buildTrafficChart(),
                const SizedBox(height: 32),
                
                // Top performing products
                const Text(
                  'Top Performing Products',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                _buildTopProductsList(),
                const SizedBox(height: 32),
                
                // Top performing deals
                const Text(
                  'Top Performing Deals',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                _buildTopDealsList(),
                const SizedBox(height: 16),
              ],
            ),
          ),
        );
      },
    );
  }
  
  Widget _buildTimeFrameSelector() {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: _timeFrames.map((timeFrame) {
          final isSelected = timeFrame == _selectedTimeFrame;
          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedTimeFrame = timeFrame;
                _generateMockAnalytics(); // Regenerate data
              });
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : Colors.transparent,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                timeFrame,
                style: TextStyle(
                  color: isSelected ? Colors.white : AppColors.textSecondary,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
  
  Widget _buildMetricCard(
    String title,
    int value,
    double change,
    IconData icon,
    Color color,
  ) {
    final isPositive = change >= 0;
    
    return Card(
      elevation: 2,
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
                Icon(icon, color: color),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: isPositive ? Colors.green.withOpacity(0.2) : Colors.red.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        isPositive ? Icons.arrow_upward : Icons.arrow_downward,
                        color: isPositive ? Colors.green : Colors.red,
                        size: 12,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        '${change.abs().toStringAsFixed(1)}%',
                        style: TextStyle(
                          color: isPositive ? Colors.green : Colors.red,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value.toString(),
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildTrafficChart() {
    // This is a simplified chart visualization
    // In a real app, you would use a charting library
    return SizedBox(
      height: 200,
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Store Traffic',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: List.generate(7, (index) {
                    final viewsHeight = _analyticsData['views']['data'][index] / 100 * 80;
                    final clicksHeight = _analyticsData['clicks']['data'][index] / 100 * 80;
                    
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                              height: viewsHeight,
                              decoration: BoxDecoration(
                                color: AppColors.primary.withOpacity(0.7),
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(4),
                                  topRight: Radius.circular(4),
                                ),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Container(
                              height: clicksHeight,
                              decoration: BoxDecoration(
                                color: Colors.orange.withOpacity(0.7),
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(4),
                                  topRight: Radius.circular(4),
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              _getDayLabel(index),
                              style: const TextStyle(
                                fontSize: 10,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.7),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Text('Views', style: TextStyle(fontSize: 12)),
                    ],
                  ),
                  const SizedBox(width: 16),
                  Row(
                    children: [
                      Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: Colors.orange.withOpacity(0.7),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Text('Clicks', style: TextStyle(fontSize: 12)),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  String _getDayLabel(int index) {
    final now = DateTime.now();
    final day = now.subtract(Duration(days: 6 - index));
    return '${day.day}/${day.month}';
  }
  
  Widget _buildTopProductsList() {
    final topProducts = _analyticsData['topProducts'];
    
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: topProducts.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          final product = topProducts[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: AppColors.primary.withOpacity(0.1),
              child: Text(
                '${index + 1}',
                style: const TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            title: Text(product['name']),
            subtitle: Text('Views: ${product['views']} | Sales: ${product['sales']}'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // View product details
            },
          );
        },
      ),
    );
  }
  
  Widget _buildTopDealsList() {
    final topDeals = _analyticsData['topDeals'];
    
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: topDeals.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          final deal = topDeals[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.orange.withOpacity(0.1),
              child: const Icon(
                Icons.local_offer_outlined,
                color: Colors.orange,
              ),
            ),
            title: Text(deal['name']),
            subtitle: Text('Views: ${deal['views']} | Saves: ${deal['saves']}'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // View deal details
            },
          );
        },
      ),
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
        } else if (index == 2) {
          NavigationHelper.navigateToReplacement(context, AppRoutes.manageDeals);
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