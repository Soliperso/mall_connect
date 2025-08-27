import 'package:flutter/material.dart';
import 'package:mall_connect/constants/routes.dart';
import 'package:mall_connect/constants/theme.dart';
import 'package:mall_connect/models/deal_model.dart';
import 'package:mall_connect/models/store_model.dart';
import 'package:mall_connect/services/mock_data_service.dart';
import 'package:mall_connect/utils/navigation_helper.dart';
import 'package:mall_connect/widgets/custom_app_bar.dart';
import 'package:mall_connect/widgets/custom_button.dart';
import 'package:intl/intl.dart';
import 'package:cached_network_image/cached_network_image.dart';

class DealDetailsScreen extends StatelessWidget {
  final DealModel deal;
  
  const DealDetailsScreen({
    super.key,
    required this.deal,
  });
  
  @override
  Widget build(BuildContext context) {
    final store = MockDataService().getStoreById(deal.storeId);
    
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Deal Details',
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border),
            onPressed: () {
              // Add to favorites
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Added to favorites'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () {
              // Share deal
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Sharing...'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Deal Image
            if (deal.imageUrl != null)
              CachedNetworkImage(
                imageUrl: deal.imageUrl!,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
                placeholder: (context, url) => const Center(
                  child: CircularProgressIndicator(),
                ),
                errorWidget: (context, url, error) => Container(
                  color: AppColors.divider,
                  height: 200,
                  width: double.infinity,
                  child: const Icon(
                    Icons.local_offer_outlined,
                    size: 64,
                    color: AppColors.textSecondary,
                  ),
                ),
              )
            else
              Container(
                color: AppColors.divider,
                height: 200,
                width: double.infinity,
                child: const Icon(
                  Icons.local_offer_outlined,
                  size: 64,
                  color: AppColors.textSecondary,
                ),
              ),
            
            // Deal details
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Deal badge
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '${deal.discountPercentage.toStringAsFixed(0)}% OFF',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: _getStatusColor(deal.status),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          _getStatusText(deal.status),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  
                  // Deal title
                  Text(
                    deal.title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  // Store info
                  if (store != null)
                    InkWell(
                      onTap: () {
                        NavigationHelper.pushRouteWithData(
                          context,
                          AppRoutes.storeDetails,
                          store,
                        );
                      },
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundImage: NetworkImage(store.logoUrl),
                            radius: 20,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  store.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                Text(
                                  store.category,
                                  style: const TextStyle(
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.chevron_right,
                            color: AppColors.textSecondary,
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 16),
                  const Divider(),
                  const SizedBox(height: 16),
                  
                  // Deal validity
                  Row(
                    children: [
                      const Icon(
                        Icons.calendar_today_outlined,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Valid from: ${DateFormat('MMM dd, yyyy').format(deal.startDate)}',
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        Icons.event_outlined,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Valid until: ${DateFormat('MMM dd, yyyy').format(deal.endDate)}',
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Divider(),
                  const SizedBox(height: 16),
                  
                  // Deal description
                  const Text(
                    'Description',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    deal.description,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 32),
                  
                  // Action buttons
                  if (deal.status == DealStatus.active)
                    Row(
                      children: [
                        Expanded(
                          child: CustomButton(
                            text: 'Save Deal',
                            onPressed: () {
                              // Save deal
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Deal saved'),
                                  duration: Duration(seconds: 2),
                                ),
                              );
                            },
                            type: ButtonType.outlined,
                            icon: Icons.bookmark_border,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: CustomButton(
                            text: 'Visit Store',
                            onPressed: () {
                              if (store != null) {
                                NavigationHelper.pushRouteWithData(
                                  context,
                                  AppRoutes.storeDetails,
                                  store,
                                );
                              }
                            },
                            icon: Icons.store,
                          ),
                        ),
                      ],
                    ),
                  if (deal.status == DealStatus.upcoming)
                    CustomButton(
                      text: 'Remind Me',
                      onPressed: () {
                        // Set reminder
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Reminder set'),
                            duration: Duration(seconds: 2),
                          ),
                        );
                      },
                      icon: Icons.notifications_outlined,
                      isFullWidth: true,
                    ),
                  if (deal.status == DealStatus.expired)
                    const Center(
                      child: Text(
                        'This deal has expired',
                        style: TextStyle(
                          color: AppColors.error,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Color _getStatusColor(DealStatus status) {
    switch (status) {
      case DealStatus.active:
        return Colors.green;
      case DealStatus.upcoming:
        return Colors.orange;
      case DealStatus.expired:
        return Colors.red;
    }
  }
  
  String _getStatusText(DealStatus status) {
    switch (status) {
      case DealStatus.active:
        return 'Active';
      case DealStatus.upcoming:
        return 'Coming Soon';
      case DealStatus.expired:
        return 'Expired';
    }
  }
}