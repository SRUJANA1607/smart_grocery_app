import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:smart_grocery_app/l10n/app_localizations.dart';
import 'package:flutter/services.dart';
import 'dart:async';

// Import screens
import 'screens/home_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/login_screen.dart';

// Import services
import 'services/cart_service.dart';
import 'services/address_service.dart';
import 'services/favorites_service.dart';

// Import models
import 'models/user.dart';

// Import constants
import 'constants/routes.dart';
import 'screens/checkout_screen.dart';
import 'screens/deals_screen.dart';
import 'screens/quick_order_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/order_history_screen.dart';

void main() {
  runApp(SmartGroceryApp());
}

class SmartGroceryApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        primaryColor: Color(0xFF2E7D32),
        colorScheme: ColorScheme.fromSwatch(
          primarySwatch: Colors.green,
        ).copyWith(
          secondary: const Color(0xFF4CAF50),
        ),
        fontFamily: 'Roboto',
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: SplashScreen(),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'),
        Locale('te'),
      ],
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case AppRoutes.splash:
            return MaterialPageRoute(builder: (context) => SplashScreen());
          case AppRoutes.login:
            return MaterialPageRoute(builder: (context) => LoginScreen());
          case AppRoutes.main:
            return MaterialPageRoute(builder: (context) => MainScreen());
          case AppRoutes.home:
            return MaterialPageRoute(
              builder: (context) => HomeScreen(
                cartService: CartService(),
                addressService: AddressService(),
                favoritesService: FavoritesService(),
              ),
            );
          case AppRoutes.cart:
            return MaterialPageRoute(
              builder: (context) => CartScreen(
                cartService: CartService(),
                addressService: AddressService(),
              ),
            );
          case AppRoutes.profile:
            return MaterialPageRoute(
              builder: (context) => ProfileScreen(
                cartService: CartService(),
                addressService: AddressService(),
                favoritesService: FavoritesService(),
              ),
            );
          case AppRoutes.checkout:
            final args = settings.arguments as Map<String, dynamic>?;
            return MaterialPageRoute(
              builder: (context) => CheckoutScreen(
                cartService: (args?['cartService'] as CartService?) ?? CartService(),
                addressService: (args?['addressService'] as AddressService?) ?? AddressService(),
              ),
            );
          case AppRoutes.deals:
            final args = settings.arguments as Map<String, dynamic>?;
            return MaterialPageRoute(
              builder: (context) => DealsScreen(
                cartService: (args?['cartService'] as CartService?) ?? CartService(),
                favoritesService: (args?['favoritesService'] as FavoritesService?) ?? FavoritesService(),
              ),
            );
          case AppRoutes.quickOrder:
            final args = settings.arguments as Map<String, dynamic>?;
            return MaterialPageRoute(
              builder: (context) => QuickOrderScreen(
                cartService: (args?['cartService'] as CartService?) ?? CartService(),
              ),
            );
          case AppRoutes.favorites:
            final args = settings.arguments as Map<String, dynamic>?;
            return MaterialPageRoute(
              builder: (context) => FavoritesScreen(
                favoritesService: (args?['favoritesService'] as FavoritesService?) ?? FavoritesService(),
                cartService: (args?['cartService'] as CartService?) ?? CartService(),
              ),
            );
          case AppRoutes.orderHistory:
            return MaterialPageRoute(builder: (context) => OrderHistoryScreen());
          default:
            return MaterialPageRoute(builder: (context) => SplashScreen());
        }
      },
    );
  }
}

// Splash Screen
class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    
    _controller.forward();
    _checkUserSession();
  }

  Future<void> _checkUserSession() async {
    // Initialize session from SharedPreferences
    await UserSession.initializeSession();
    
    // Wait for splash animation to complete
    await Future.delayed(Duration(seconds: 3));
    
    if (mounted) {
      if (UserSession.isLoggedIn) {
        Navigator.pushReplacementNamed(context, AppRoutes.main);
      } else {
        Navigator.pushReplacementNamed(context, AppRoutes.login);
      }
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
      backgroundColor: Color(0xFF2E7D32),
      body: Center(
        child: FadeTransition(
          opacity: _animation,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(
                  Icons.shopping_cart,
                  color: Color(0xFF2E7D32),
                  size: 50,
                ),
              ),
              SizedBox(height: 20),
              Text(
                'Smart Grocery',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Fresh groceries delivered to your door',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Main Screen with Bottom Navigation
class MainScreen extends StatefulWidget {
  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  final CartService _cartService = CartService();
  final AddressService _addressService = AddressService();
  final FavoritesService _favoritesService = FavoritesService();

  late List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _initializeServices();
    _screens = [
      HomeScreen(
        cartService: _cartService,
        addressService: _addressService,
        favoritesService: _favoritesService,
      ),
      CartScreen(
        cartService: _cartService,
        addressService: _addressService,
      ),
      ProfileScreen(
        cartService: _cartService,
        addressService: _addressService,
        favoritesService: _favoritesService,
      ),
    ];
  }

  Future<void> _initializeServices() async {
    await _cartService.init();
    await _favoritesService.init();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: AnimatedBuilder(
        animation: _cartService,
        builder: (context, child) {
          return BottomNavigationBar(
            currentIndex: _currentIndex,
            onTap: (index) {
              setState(() => _currentIndex = index);
              HapticFeedback.lightImpact();
            },
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.white,
            selectedItemColor: Color(0xFF2E7D32),
            unselectedItemColor: Colors.grey[600],
            items: [
              BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Stack(
                  children: [
                    Icon(Icons.shopping_cart),
                    if (_cartService.itemCount > 0)
                      Positioned(
                        right: 0,
                        top: 0,
                        child: Container(
                          padding: EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          constraints: BoxConstraints(
                            minWidth: 16,
                            minHeight: 16,
                          ),
                          child: Text(
                            '${_cartService.itemCount}',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                  ],
                ),
                label: 'Cart',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: 'Profile',
              ),
            ],
          );
        },
      ),
    );
  }
}