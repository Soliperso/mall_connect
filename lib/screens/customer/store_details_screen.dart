import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:mall_connect/constants/routes.dart';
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

class StoreDetailsScreen extends StatefulWidget {
  final StoreModel store;
  
  const StoreDetailsScreen({
    super.key,
    required this.store,
  });
  
  @override
  State<StoreDetailsScreen> createState() => _StoreDetailsScreenState();
}

class _StoreDetailsScreenState extends State<StoreDetailsScreen> with SingleTickerProviderStateMixin {
  final MockDataService _mockDataService = MockDataService();
  late TabController _tabController;
  bool _isLoading = true;
  List<ProductModel> _products = [];
  List<DealModel> _deals = [];
  bool _isFavorite = false;
  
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
      _products = _mockDataService.getProductsByStore(widget.store.id);
      _deals = _mockDataService.getDealsByStore(widget.store.id);
      _isLoading = false;
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _isLoading
          ? const LoadingWidget(message: 'Loading store details...')
          : NestedScrollView(
              headerSliverBuilder: (context, innerBoxIsScrolled) {
                return [
                  SliverAppBar(
                    expandedHeight: 200,
                    pinned: true,
                    flexibleSpace: FlexibleSpaceBar(
                      background: _buildStoreHeader(),
                    ),
                    title: innerBoxIsScrolled
                        ? Text(widget.store.name)
                        : null,
                    actions: [
                      IconButton(
                        icon: Icon(
                          _isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: _isFavorite ? Colors.red : null,
                        ),
                        onPressed: () {
                          setState(() {
                            _isFavorite = !_isFavorite;
                          });
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                _isFavorite
                                    ? 'Added to favorites'
                                    : 'Removed from favorites',
                              ),
                              duration: const Duration(seconds: 2),
                            ),
                          );
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.share),
                        onPressed: () {
                          // Share store
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Sharing...'),
                              duration: Duration(seconds: 2),
                            ),
                          );
                        },
                      ),
                    ],
                    bottom: TabBar(
                      controller: _tabController,
                      tabs: const [
                        Tab(text: 'Info'),
                        Tab(text: 'Products'),
                        Tab(text: 'Deals'),
                      ],
                      indicatorColor: AppColors.primary,
                      labelColor: AppColors.primary,
                      unselectedLabelColor: AppColors.textSecondary,
                    ),
                  ),
                ];
              },
              body: TabBarView(
                controller: _tabController,
                children: [
                  _buildInfoTab(),
                  _buildProductsTab(),
                  _buildDealsTab(),
                ],
              ),
            ),
    );
  }
  
  Widget _buildStoreHeader() {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Banner image
        widget.store.bannerUrl != null
            ? CachedNetworkImage(
                imageUrl: widget.store.bannerUrl!,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  color: AppColors.divider,
                ),
                errorWidget: (context, url, error) => Container(
                  color: AppColors.divider,
                  child: const Icon(
                    Icons.image_not_supported_outlined,
                    color: AppColors.textSecondary,
                    size: 48,
                  ),
                ),
              )
            : Container(
                color: AppColors.divider,
                child: const Icon(
                  Icons.store_outlined,
                  color: AppColors.textSecondary,
                  size: 48,
                ),
              ),
        
        // Gradient overlay
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.transparent,
                Colors.black.withOpacity(0.7),
              ],
            ),
          ),
        ),
        
        // Store info
        Positioned(
          left: 16,
          right: 16,
          bottom: 16,
          child: Row(
            children: [
              // Store logo
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(2),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: CachedNetworkImage(
                    imageUrl: widget.store.logoUrl,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => const Center(
                      child: CircularProgressIndicator(),
                    ),
                    errorWidget: (context, url, error) => const Icon(
                      Icons.store,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              
              // Store name and category
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.store.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.store.category,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
  
  Widget _buildInfoTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Description
        const Text(
          'About',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          widget.store.description,
          style: const TextStyle(
            fontSize: 16,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 24),
        
        // Location
        const Text(
          'Location',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            const Icon(
              Icons.location_on_outlined,
              color: AppColors.primary,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                widget.store.location,
                style: const TextStyle(
                  fontSize: 16,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        
        // Operating Hours
        const Text(
          'Operating Hours',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        if (widget.store.operatingHours != null) ...[
          _buildOperatingHours('Monday', widget.store.operatingHours!['monday']),
          _buildOperatingHours('Tuesday', widget.store.operatingHours!['tuesday']),
          _buildOperatingHours('Wednesday', widget.store.operatingHours!['wednesday']),
          _buildOperatingHours('Thursday', widget.store.operatingHours!['thursday']),
          _buildOperatingHours('Friday', widget.store.operatingHours!['friday']),
          _buildOperatingHours('Saturday', widget.store.operatingHours!['saturday']),
          _buildOperatingHours('Sunday', widget.store.operatingHours!['sunday']),
        ] else
          const Text('Operating hours not available.'),
        const SizedBox(height: 24),
        
        // Contact
        const Text(
          'Contact',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            const Icon(
              Icons.email_outlined,
              color: AppColors.primary,
            ),
            const SizedBox(width: 8),
            Text(
              widget.store.contactEmail,
              style: const TextStyle(
                fontSize: 16,
              ),
            ),
          ],
        ),
        if (widget.store.contactPhone != null) ...[
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(
                Icons.phone_outlined,
                color: AppColors.primary,
              ),
              const SizedBox(width: 8),
              Text(
                widget.store.contactPhone!,
                style: const TextStyle(
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ],
        const SizedBox(height: 32),
        
        // Action buttons
        Row(
          children: [
            Expanded(
              child: CustomButton(
                text: 'Call Store',
                onPressed: () {
                  // Call store
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Calling store...'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                },
                type: ButtonType.outlined,
                icon: Icons.phone,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: CustomButton(
                text: 'Get Directions',
                onPressed: () {
                  // Get directions
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Getting directions...'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                },
                icon: Icons.directions,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
      ],
    );
  }
  
  Widget _buildOperatingHours(String day, Map<String, dynamic>? hours) {
    if (hours == null) {
      return ListTile(
        dense: true,
        contentPadding: EdgeInsets.zero,
        title: Text(
          day,
          style: const TextStyle(
            fontWeight: FontWeight.w500,
          ),
        ),
        trailing: const Text('Closed'),
      );
    }
    
    return ListTile(
      dense: true,
      contentPadding: EdgeInsets.zero,
      title: Text(
        day,
        style: const TextStyle(
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: Text('${hours['open']} - ${hours['close']}'),
    );
  }
  
  Widget _buildProductsTab() {
    if (_products.isEmpty) {
      return const Center(
        child: EmptyPlaceholder(
          message: 'No products available',
          icon: Icons.inventory_2_outlined,
        ),
      );
    }
    
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.7,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: _products.length,
      itemBuilder: (context, index) {
        final product = _products[index];
        return ProductCard(
          product: product,
          onTap: () {
            // Show product details
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Viewing ${product.name}'),
                duration: const Duration(seconds: 2),
              ),
            );
          },
        );
      },
    );
  }
  
  Widget _buildDealsTab() {
    if (_deals.isEmpty) {
      return const Center(
        child: EmptyPlaceholder(
          message: 'No deals available',
          icon: Icons.local_offer_outlined,
        ),
      );
    }
    
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _deals.length,
      itemBuilder: (context, index) {
        final deal = _deals[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: DealCard(
            deal: deal,
            onTap: () {
              NavigationHelper.pushRouteWithData(
                context,
                AppRoutes.dealDetails,
                deal,
              );
            },
            isHorizontal: true,
            showStoreName: false,
          ),
        );
      },
    );
  }
}