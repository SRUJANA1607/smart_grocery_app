import 'package:flutter/material.dart';
import 'package:smart_grocery_app/l10n/app_localizations.dart';
import 'package:flutter/services.dart';
import '../models/product.dart';
import '../services/cart_service.dart';
import '../services/address_service.dart';
import '../services/favorites_service.dart';
import '../services/mock_api.dart';
import '../widgets/product_card.dart';
import '../constants/routes.dart';
import 'faq_screen.dart';

class HomeScreen extends StatefulWidget {
  final CartService cartService;
  final AddressService addressService;
  final FavoritesService favoritesService;

  HomeScreen({
    required this.cartService,
    required this.addressService,
    required this.favoritesService,
  });

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  List<Product> _products = [];
  List<Product> _featuredProducts = [];
  bool _isLoading = true;
  bool _hasError = false;
  String _errorMessage = '';
  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 1000),
      vsync: this,
    );
    _slideAnimation = Tween<Offset>(
      begin: Offset(0, 1),
      end: Offset(0, 0),
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutBack,
    ));
    
    _loadProducts();
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _loadProducts() async {
    try {
      setState(() {
        _isLoading = true;
        _hasError = false;
        _errorMessage = '';
      });
      
      final products = await ApiService.getProducts();
      setState(() {
        _products = products;
        _featuredProducts = products.where((p) => p.rating >= 4.5).take(4).toList();
        _isLoading = false;
        _hasError = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _hasError = true;
        _errorMessage = 'Failed to load products. Please try again.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Color(0xFF2E7D32),
        title: Text(AppLocalizations.of(context)!.appTitle, style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        actions: [
          AnimatedBuilder(
            animation: widget.cartService,
            builder: (context, child) {
              return IconButton(
                icon: Stack(
                  children: [
                    Icon(Icons.notifications, color: Colors.white),
                    if (widget.cartService.itemCount > 0)
                      Positioned(
                        right: 0,
                        top: 0,
                        child: Container(
                          padding: EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            '${widget.cartService.itemCount}',
                            style: TextStyle(color: Colors.white, fontSize: 10),
                          ),
                        ),
                      ),
                  ],
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('You have ${widget.cartService.itemCount} items in cart')),
                  );
                },
              );
            },
          ),
        ],
      ),
      body: _isLoading
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF2E7D32)),
                  ),
                  SizedBox(height: 16),
                  Text(
                    AppLocalizations.of(context)!.loadingProducts,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            )
          : _hasError
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline,
                        size: 64,
                        color: Colors.grey[400],
                      ),
                      SizedBox(height: 16),
                      Text(
                        AppLocalizations.of(context)!.failedToLoadProducts,
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 16,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: _loadProducts,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF2E7D32),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text(
                          AppLocalizations.of(context)!.retry,
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                )
              : RefreshIndicator(
                  onRefresh: _loadProducts,
                  child: SingleChildScrollView(
                    physics: AlwaysScrollableScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildAddressBar(),
                        _buildBannerSection(),
                        _buildQuickActions(),
                        _buildSectionTitle(AppLocalizations.of(context)!.featuredProducts),
                        _buildFeaturedProducts(),
                        _buildSectionTitle(AppLocalizations.of(context)!.allProducts),
                        _buildProductGrid(),
                      ],
                    ),
                  ),
                ),
    );
  }

  Widget _buildAddressBar() {
    return AnimatedBuilder(
      animation: widget.addressService,
      builder: (context, child) {
        final selectedAddress = widget.addressService.selectedAddress;
        return Container(
          padding: EdgeInsets.all(16),
          color: Color(0xFF2E7D32),
          child: Row(
            children: [
              Icon(Icons.location_on, color: Colors.white, size: 20),
              SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Deliver to: ${selectedAddress?.title ?? 'Select Address'}',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      selectedAddress?.fullAddress ?? 'Tap to select delivery address',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 11,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: _openAddressSelection,
                child: Icon(Icons.keyboard_arrow_down, color: Colors.white70, size: 20),
              ),
            ],
          ),
        );
      },
    );
  }

  void _openAddressSelection() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        final addresses = widget.addressService.addresses;
        return ListView(
          children: addresses.map((a) => RadioListTile<int>(
            value: a.id,
            groupValue: widget.addressService.selectedAddress?.id,
            onChanged: (val) {
              if (val != null) {
                widget.addressService.selectAddress(val);
                HapticFeedback.lightImpact();
                Navigator.pop(context);
                setState(() {});
              }
            },
            title: Text(a.title),
            subtitle: Text(a.fullAddress),
          )).toList(),
        );
      },
    );
  }

  Widget _buildBannerSection() {
    return SlideTransition(
      position: _slideAnimation,
      child: Container(
        margin: EdgeInsets.all(16),
        height: 180,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF4CAF50), Color(0xFF2E7D32)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Stack(
          children: [
            Positioned(
              right: 20,
              top: 20,
              child: Text('🛒', style: TextStyle(fontSize: 60)),
            ),
            Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Fresh Groceries',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Delivered to Your Door',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 15),
                  ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Browse our amazing products below!')),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Color(0xFF2E7D32),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: Text('Shop Now'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions() {
    final actions = [
      {'icon': Icons.local_offer, 'title': 'Deals', 'color': Colors.orange, 'tap': () {
        Navigator.pushNamed(context, AppRoutes.deals, arguments: {
          'cartService': widget.cartService,
          'favoritesService': widget.favoritesService,
        });
      }},
      {'icon': Icons.schedule, 'title': 'Quick Order', 'color': Colors.blue, 'tap': () {
        Navigator.pushNamed(context, AppRoutes.quickOrder, arguments: {
          'cartService': widget.cartService,
        });
      }},
      {'icon': Icons.favorite, 'title': 'Favorites', 'color': Colors.red, 'tap': () {
        Navigator.pushNamed(context, AppRoutes.favorites, arguments: {
          'favoritesService': widget.favoritesService,
          'cartService': widget.cartService,
        });
      }},
      {'icon': Icons.support_agent, 'title': 'Support', 'color': Colors.purple, 'tap': () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => FAQScreen()));
      }},
    ];

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: actions.map((action) {
          return GestureDetector(
            onTap: () {
              HapticFeedback.lightImpact();
              final tap = action['tap'] as void Function()?;
              tap?.call();
            },
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: (action['color'] as Color).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    action['icon'] as IconData,
                    color: action['color'] as Color,
                    size: 24,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  action['title'] as String,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey[700],
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 24, 16, 12),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.grey[800],
        ),
      ),
    );
  }

  Widget _buildFeaturedProducts() {
    return Container(
      height: 200,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16),
        itemCount: _featuredProducts.length,
        itemBuilder: (context, index) {
          final product = _featuredProducts[index];
          return Container(
            width: 160,
            margin: EdgeInsets.only(right: 12),
            child: ProductCard(
              product: product,
              onAddToCart: () {
                widget.cartService.addItem(product);
                HapticFeedback.lightImpact();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${product.name} added to cart')),
                );
              },
              favoritesService: widget.favoritesService,
            ),
          );
        },
      ),
    );
  }

  Widget _buildProductGrid() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.75,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: _products.length,
        itemBuilder: (context, index) {
          final product = _products[index];
          return TweenAnimationBuilder<double>(
            duration: Duration(milliseconds: 300 + (index % 6) * 30),
            tween: Tween(begin: 0.9, end: 1.0),
            curve: Curves.easeOut,
            builder: (context, value, child) {
              return AnimatedOpacity(
                duration: Duration(milliseconds: 250),
                opacity: value.clamp(0.0, 1.0),
                child: Transform.scale(
                  scale: value,
                  child: child,
                ),
              );
            },
            child: ProductCard(
              product: product,
              onAddToCart: () {
                widget.cartService.addItem(product);
                HapticFeedback.lightImpact();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${product.name} added to cart')),
                );
              },
              favoritesService: widget.favoritesService,
            ),
          );
        },
      ),
    );
  }
}
