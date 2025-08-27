import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:mall_connect/constants/routes.dart';
import 'package:mall_connect/constants/theme.dart';
import 'package:mall_connect/providers/app_provider.dart';
import 'package:mall_connect/providers/user_provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
      ),
    );
    
    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
      ),
    );
    
    _controller.forward();
    
    // Start initialization after animation begins
    Future.microtask(() => _initializeApp());
  }

  Future<void> _initializeApp() async {
    // Ensure we wait for animation and a minimum splash display time
    await Future.delayed(const Duration(seconds: 3));
    
    // Check if the app provider has completed initialization
    final appProvider = Provider.of<AppProvider>(context, listen: false);
    
    // Wait for app initialization if not already done
    if (!appProvider.isInitialized) {
      // Check periodically until initialization is complete or timeout
      int attempts = 0;
      const maxAttempts = 10; // Timeout after 10 attempts
      
      while (!appProvider.isInitialized && attempts < maxAttempts) {
        await Future.delayed(const Duration(milliseconds: 300));
        attempts++;
      }
    }
    
    // Now it's safe to check user login status
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    
    // Navigate to appropriate screen
    if (userProvider.isLoggedIn) {
      if (userProvider.isCustomer) {
        context.go(AppRoutes.customerHome);
      } else if (userProvider.isStoreOwner) {
        context.go(AppRoutes.storeOwnerHome);
      } else {
        context.go(AppRoutes.login);
      }
    } else {
      context.go(AppRoutes.login);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return FadeTransition(
                  opacity: _fadeAnimation,
                  child: ScaleTransition(
                    scale: _scaleAnimation,
                    child: child,
                  ),
                );
              },
              child: Column(
                children: [
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(
                      Icons.shopping_bag,
                      size: 80,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Mall Connect',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Find the best deals in your mall',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 64),
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}