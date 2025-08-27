import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mall_connect/constants/strings.dart';
import 'package:mall_connect/providers/app_provider.dart';
import 'package:mall_connect/providers/cart_provider.dart';
import 'package:mall_connect/providers/store_provider.dart';
import 'package:mall_connect/providers/theme_provider.dart';
import 'package:mall_connect/providers/user_provider.dart';
import 'package:mall_connect/routes/app_router.dart';
import 'package:mall_connect/services/mock_data_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize mock data service
  await MockDataService().initialize();
  
  // Create app provider
  final appProvider = AppProvider();
  
  // Initialize app provider
  await appProvider.init();
  
  runApp(MyApp(appProvider: appProvider));
}

class MyApp extends StatelessWidget {
  final AppProvider appProvider;
  
  const MyApp({super.key, required this.appProvider});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AppProvider>.value(value: appProvider),
        ChangeNotifierProvider<UserProvider>.value(value: appProvider.userProvider),
        ChangeNotifierProvider<StoreProvider>.value(value: appProvider.storeProvider),
        ChangeNotifierProvider<CartProvider>.value(value: appProvider.cartProvider),
        ChangeNotifierProvider<ThemeProvider>.value(value: appProvider.themeProvider),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, _) {
          return MaterialApp.router(
            title: AppStrings.appName,
            theme: themeProvider.getCurrentTheme(context),
            darkTheme: themeProvider.getCurrentTheme(context),
            themeMode: themeProvider.themeMode,
            debugShowCheckedModeBanner: false,
            routerConfig: AppRouter.router,
          );
        },
      ),
    );
  }
}
