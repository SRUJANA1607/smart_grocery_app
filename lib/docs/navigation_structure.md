# Navigation Structure

## Overview
The app uses named routes for consistent navigation throughout the application. All route names are defined in constants to prevent typos and ensure consistency.

## Route Constants
All route names are defined in `lib/constants/routes.dart`:

```dart
class AppRoutes {
  static const String splash = '/splash';
  static const String login = '/login';
  static const String main = '/main';
  static const String home = '/home';
  static const String cart = '/cart';
  static const String profile = '/profile';
}
```

## Navigation Flow

### 1. App Launch
- **Entry Point**: `SplashScreen` (home route)
- **Duration**: 3 seconds with animation
- **Logic**: 
  - If user is logged in → Navigate to `/main`
  - If user is not logged in → Navigate to `/login`

### 2. Authentication Flow
- **Login Screen**: `/login`
  - Shows login form with email/password
  - Guest login option available
  - After successful login → Navigate to `/main`

### 3. Main App Flow
- **Main Screen**: `/main`
  - Contains bottom navigation bar
  - Uses `IndexedStack` to preserve state of child screens
  - Bottom navigation tabs:
    - **Home**: Shows home screen content
    - **Cart**: Shows shopping cart
    - **Profile**: Shows user profile

### 4. Individual Screen Routes
- **Home Screen**: `/home` (standalone route)
- **Cart Screen**: `/cart` (standalone route)  
- **Profile Screen**: `/profile` (standalone route)

## Key Features

### State Preservation
- `MainScreen` uses `IndexedStack` to preserve state of all child screens
- Bottom navigation switches between screens without rebuilding them
- Cart state is maintained across navigation

### Navigation Methods
- `Navigator.pushReplacementNamed()` - Replaces current screen
- `Navigator.pushNamed()` - Adds new screen to stack
- `Navigator.pop()` - Returns to previous screen
- `Navigator.pushNamedAndRemoveUntil()` - Clears stack and navigates

### Route Generator
The app uses `onGenerateRoute` instead of static routes for better control:
- Centralized route management
- Easy to add route parameters
- Better error handling
- Consistent service injection

## Usage Examples

### Basic Navigation
```dart
// Navigate to login
Navigator.pushReplacementNamed(context, AppRoutes.login);

// Navigate to main app
Navigator.pushReplacementNamed(context, AppRoutes.main);

// Navigate to specific screen
Navigator.pushNamed(context, AppRoutes.cart);
```

### Using Navigation Helper
```dart
import '../utils/navigation_helper.dart';

// Navigate to login
NavigationHelper.navigateToLogin(context);

// Navigate to main
NavigationHelper.navigateToMain(context);

// Navigate back
NavigationHelper.navigateBack(context);
```

## Service Injection
Each route properly injects required services:
- `CartService` - For cart state management
- `AddressService` - For address management  
- `FavoritesService` - For favorites functionality

## Best Practices
1. Always use route constants instead of hardcoded strings
2. Use `pushReplacementNamed` for authentication flows
3. Use `pushNamed` for adding screens to stack
4. Use `IndexedStack` in main navigation to preserve state
5. Inject services at the route level for consistency
