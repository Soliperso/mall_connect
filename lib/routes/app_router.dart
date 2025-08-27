import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mall_connect/constants/routes.dart';
import 'package:mall_connect/models/deal_model.dart';
import 'package:mall_connect/models/product_model.dart';
import 'package:mall_connect/models/store_model.dart';
import 'package:mall_connect/screens/auth/login_screen.dart';
import 'package:mall_connect/screens/auth/register_screen.dart';
import 'package:mall_connect/screens/common/profile_screen.dart';
import 'package:mall_connect/screens/common/splash_screen.dart';
import 'package:mall_connect/screens/customer/cart_screen.dart';
import 'package:mall_connect/screens/customer/checkout_screen.dart';
import 'package:mall_connect/screens/customer/customer_home_screen.dart';
import 'package:mall_connect/screens/customer/deal_details_screen.dart';
import 'package:mall_connect/screens/customer/deals_screen.dart';
import 'package:mall_connect/screens/customer/favorites_screen.dart';
import 'package:mall_connect/screens/customer/store_details_screen.dart';
import 'package:mall_connect/screens/customer/stores_screen.dart';
import 'package:mall_connect/screens/store_owner/add_deal_screen.dart';
import 'package:mall_connect/screens/store_owner/add_product_screen.dart';
import 'package:mall_connect/screens/store_owner/analytics_screen.dart';
import 'package:mall_connect/screens/store_owner/edit_product_screen.dart';
import 'package:mall_connect/screens/store_owner/inventory_screen.dart';
import 'package:mall_connect/screens/store_owner/manage_deals_screen.dart';
import 'package:mall_connect/screens/store_owner/store_owner_home_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.splash,
    debugLogDiagnostics: true,
    routes: [
      // Splash and Auth Routes
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) => const RegisterScreen(),
      ),
      
      // Customer Routes
      GoRoute(
        path: AppRoutes.customerHome,
        builder: (context, state) => const CustomerHomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.deals,
        builder: (context, state) => const DealsScreen(),
      ),
      GoRoute(
        path: AppRoutes.stores,
        builder: (context, state) {
          final categoryData = state.extra as Map<String, dynamic>?;
          return StoresScreen(selectedCategory: categoryData?['category']);
        },
      ),
      GoRoute(
        path: AppRoutes.favorites,
        builder: (context, state) => const FavoritesScreen(),
      ),
      GoRoute(
        path: AppRoutes.dealDetails,
        builder: (context, state) {
          final deal = state.extra as DealModel;
          return DealDetailsScreen(deal: deal);
        },
      ),
      GoRoute(
        path: AppRoutes.storeDetails,
        builder: (context, state) {
          final store = state.extra as StoreModel;
          return StoreDetailsScreen(store: store);
        },
      ),
      GoRoute(
        path: AppRoutes.cart,
        builder: (context, state) => const CartScreen(),
      ),
      GoRoute(
        path: AppRoutes.checkout,
        builder: (context, state) => const CheckoutScreen(),
      ),
      
      // Store Owner Routes
      GoRoute(
        path: AppRoutes.storeOwnerHome,
        builder: (context, state) => const StoreOwnerHomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.inventory,
        builder: (context, state) => const InventoryScreen(),
      ),
      GoRoute(
        path: AppRoutes.addProduct,
        builder: (context, state) => const AddProductScreen(),
      ),
      GoRoute(
        path: AppRoutes.editProduct,
        builder: (context, state) {
          final product = state.extra as ProductModel;
          return EditProductScreen(product: product);
        },
      ),
      GoRoute(
        path: AppRoutes.manageDeals,
        builder: (context, state) => const ManageDealsScreen(),
      ),
      GoRoute(
        path: AppRoutes.addDeal,
        builder: (context, state) => const AddDealScreen(),
      ),
      GoRoute(
        path: AppRoutes.analytics,
        builder: (context, state) => const AnalyticsScreen(),
      ),
      
      // Common Routes
      GoRoute(
        path: AppRoutes.profile,
        builder: (context, state) => const ProfileScreen(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('No route defined for ${state.uri.path}'),
      ),
    ),
  );
  
  // Helper method to navigate with extra data
  static void navigateToWithData(BuildContext context, String routeName, Object data) {
    context.go(routeName, extra: data);
  }
  
  // Helper method for simple navigation
  static void navigateTo(BuildContext context, String routeName) {
    context.go(routeName);
  }
  
  // Helper method to go back
  static void goBack(BuildContext context) {
    context.pop();
  }
}