# Navigation Migration Guide

This guide outlines how to migrate from the traditional Navigator API to the new go_router implementation in our application.

## Migration Overview

We are migrating from Flutter's Navigator API to the go_router package for several benefits:

- Declarative routing
- Type-safe routing
- Deep linking support
- Nested navigation support
- Path parameters and query parameters support
- Better navigation state management

## How to Migrate

1. Replace all navigation calls with the `NavigationHelper` methods:

### Before (Navigator API):

```dart
// Navigate to a new screen
Navigator.pushNamed(context, AppRoutes.someRoute);

// Navigate with replacement
Navigator.pushReplacementNamed(context, AppRoutes.someRoute);

// Navigate with arguments
Navigator.pushNamed(
  context, 
  AppRoutes.someRoute,
  arguments: someObject,
);

// Go back
Navigator.pop(context);
```

### After (go_router via NavigationHelper):

```dart
// Navigate to a new screen
NavigationHelper.pushRoute(context, AppRoutes.someRoute);

// Navigate with replacement
NavigationHelper.navigateToReplacement(context, AppRoutes.someRoute);

// Navigate with data
NavigationHelper.navigateToWithData(context, AppRoutes.someRoute, someObject);

// Go back
NavigationHelper.goBack(context);
```

## Migration Checklist

For each screen, do the following:

1. Add the import for the NavigationHelper:
   ```dart
   import 'package:mall_connect/utils/navigation_helper.dart';
   ```

2. Replace all Navigator calls with the appropriate NavigationHelper methods.

3. Update any code that accesses route arguments to use the go_router way:

### Before (Navigator API):
```dart
final args = ModalRoute.of(context)!.settings.arguments as SomeType;
```

### After (go_router):
```dart
// The arguments are already passed to the constructor through state.extra
// So you usually don't need to access them this way
```

## Getting and Passing Route Parameters

### Named route parameters:

```dart
// Route definition in app_router.dart
GoRoute(
  path: '/user/:userId',
  builder: (context, state) {
    final userId = state.pathParameters['userId'];
    return UserDetailScreen(userId: userId);
  },
)

// Navigating to this route
NavigationHelper.navigateTo(context, '/user/123');
```

### Query parameters:

```dart
// Route definition in app_router.dart
GoRoute(
  path: '/search',
  builder: (context, state) {
    final query = state.uri.queryParameters['q'];
    return SearchResultsScreen(query: query);
  },
)

// Navigating to this route
NavigationHelper.navigateTo(context, '/search?q=example');
```

## Testing

After migrating each screen, make sure to test all navigation paths to ensure they work correctly.

## Need Help?

If you encounter any issues during migration, please refer to:

1. The `NavigationHelper` class documentation
2. The sample screens that have already been migrated (login_screen.dart, register_screen.dart)
3. The go_router package documentation: https://pub.dev/packages/go_router