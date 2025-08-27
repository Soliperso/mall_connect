import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Helper class for navigation using go_router
/// Use this instead of Navigator for all navigation
class NavigationHelper {
  /// Navigate to a route with replacement
  static void navigateToReplacement(BuildContext context, String routeName) {
    context.go(routeName);
  }

  /// Navigate to a route with data
  static void navigateToWithData(BuildContext context, String routeName, Object data) {
    context.go(routeName, extra: data);
  }

  /// Navigate to a route
  static void navigateTo(BuildContext context, String routeName) {
    context.go(routeName);
  }

  /// Push a route (preserves current route in stack)
  static void pushRoute(BuildContext context, String routeName) {
    context.push(routeName);
  }

  /// Push a route with data (preserves current route in stack)
  static void pushRouteWithData(BuildContext context, String routeName, Object data) {
    context.push(routeName, extra: data);
  }

  /// Go back to previous route
  static void goBack(BuildContext context) {
    context.pop();
  }
}