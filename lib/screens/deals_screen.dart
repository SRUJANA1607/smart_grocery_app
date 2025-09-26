import 'package:flutter/material.dart';
import '../services/mock_api.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import '../services/favorites_service.dart';
import '../services/cart_service.dart';

class DealsScreen extends StatefulWidget {
  final CartService cartService;
  final FavoritesService favoritesService;
  DealsScreen({required this.cartService, required this.favoritesService});

  @override
  _DealsScreenState createState() => _DealsScreenState();
}

class _DealsScreenState extends State<DealsScreen> {
  List<Product> _deals = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final products = await ApiService.getProducts();
    setState(() {
      _deals = products.where((p) => p.rating >= 4.5).toList();
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Deals', style: TextStyle(color: Colors.white)),
        backgroundColor: Color(0xFF2E7D32),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: _loading
          ? Center(child: CircularProgressIndicator())
          : GridView.builder(
              padding: EdgeInsets.all(16),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: _deals.length,
              itemBuilder: (context, index) {
                final product = _deals[index];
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


