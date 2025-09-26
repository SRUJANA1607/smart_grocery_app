import 'package:flutter/material.dart';
import '../services/favorites_service.dart';
import '../services/mock_api.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import '../services/cart_service.dart';

class FavoritesScreen extends StatefulWidget {
  final FavoritesService favoritesService;
  final CartService cartService;
  FavoritesScreen({required this.favoritesService, required this.cartService});

  @override
  _FavoritesScreenState createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  List<Product> _all = [];
  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final products = await ApiService.getProducts();
    setState(() => _all = products);
  }

  @override
  Widget build(BuildContext context) {
    final favIds = widget.favoritesService.favoriteIds.toSet();
    final favProducts = _all.where((p) => favIds.contains(p.id)).toList();
    return Scaffold(
      appBar: AppBar(
        title: Text('Favorites', style: TextStyle(color: Colors.white)),
        backgroundColor: Color(0xFF2E7D32),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: favProducts.isEmpty
          ? Center(child: Text('No favorites yet'))
          : GridView.builder(
              padding: EdgeInsets.all(16),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: favProducts.length,
              itemBuilder: (context, index) {
                final product = favProducts[index];
                return ProductCard(
                  product: product,
                  onAddToCart: () => widget.cartService.addItem(product),
                  favoritesService: widget.favoritesService,
                );
              },
            ),
    );
  }
}


