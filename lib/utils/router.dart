import 'package:flutter/material.dart';
import 'package:mall_connect/constants/routes.dart';
import 'package:mall_connect/models/deal_model.dart';
import 'package:mall_connect/models/product_model.dart';
import 'package:mall_connect/models/store_model.dart';
import 'package:mall_connect/screens/auth/login_screen.dart';
import 'package:mall_connect/screens/auth/register_screen.dart';
import 'package:mall_connect/screens/common/profile_screen.dart';
import 'package:mall_connect/screens/common/splash_screen.dart';
import 'package:mall_connect/screens/customer/customer_home_screen.dart';
import 'package:mall_connect/screens/customer/deals_screen.dart';
import 'package:mall_connect/screens/customer/favorites_screen.dart';
import 'package:mall_connect/screens/customer/stores_screen.dart';
import 'package:mall_connect/screens/customer/deal_details_screen.dart';
import 'package:mall_connect/screens/customer/store_details_screen.dart';
import 'package:mall_connect/screens/store_owner/add_deal_screen.dart';
import 'package:mall_connect/screens/store_owner/add_product_screen.dart';
import 'package:mall_connect/screens/store_owner/analytics_screen.dart';
import 'package:mall_connect/screens/store_owner/edit_product_screen.dart';
import 'package:mall_connect/screens/store_owner/inventory_screen.dart';
import 'package:mall_connect/screens/store_owner/manage_deals_screen.dart';
import 'package:mall_connect/screens/store_owner/store_owner_home_screen.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      
      case AppRoutes.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      
      case AppRoutes.register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      
      case AppRoutes.customerHome:
        return MaterialPageRoute(builder: (_) => const CustomerHomeScreen());
      
      case AppRoutes.storeOwnerHome:
        return MaterialPageRoute(builder: (_) => const StoreOwnerHomeScreen());
      
      case AppRoutes.dealDetails:
        final deal = settings.arguments as DealModel;
        return MaterialPageRoute(builder: (_) => DealDetailsScreen(deal: deal));
      
      case AppRoutes.storeDetails:
        final store = settings.arguments as StoreModel;
        return MaterialPageRoute(builder: (_) => StoreDetailsScreen(store: store));
      
      case AppRoutes.profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
        
      case AppRoutes.deals:
        return MaterialPageRoute(builder: (_) => const DealsScreen());
        
      case AppRoutes.stores:
        return MaterialPageRoute(builder: (_) => const StoresScreen());
        
      case AppRoutes.favorites:
        return MaterialPageRoute(builder: (_) => const FavoritesScreen());
      
      case AppRoutes.inventory:
        return MaterialPageRoute(builder: (_) => const InventoryScreen());
      
      case AppRoutes.addProduct:
        return MaterialPageRoute(builder: (_) => const AddProductScreen());
      
      case AppRoutes.editProduct:
        final product = settings.arguments as ProductModel;
        return MaterialPageRoute(builder: (_) => EditProductScreen(product: product));
      
      case AppRoutes.manageDeals:
        return MaterialPageRoute(builder: (_) => const ManageDealsScreen());
      
      case AppRoutes.addDeal:
        return MaterialPageRoute(builder: (_) => const AddDealScreen());
      
      case AppRoutes.analytics:
        return MaterialPageRoute(builder: (_) => const AnalyticsScreen());
      
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}

class FadePageRoute<T> extends PageRouteBuilder<T> {
  final Widget page;

  FadePageRoute({required this.page})
      : super(
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
        );
}

class SlidePageRoute<T> extends PageRouteBuilder<T> {
  final Widget page;

  SlidePageRoute({required this.page})
      : super(
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            var begin = const Offset(1.0, 0.0);
            var end = Offset.zero;
            var curve = Curves.ease;
            var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
            return SlideTransition(
              position: animation.drive(tween),
              child: child,
            );
          },
        );
}