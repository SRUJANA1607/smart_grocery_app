import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/product.dart';
import '../services/mock_api.dart';

class CartService extends ChangeNotifier {
  List<CartItem> _items = [];
  bool _isLoading = false;
  
  List<CartItem> get items => _items;
  bool get isLoading => _isLoading;
  
  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);
  
  double get totalAmount => _items.fold(
      0, (sum, item) => sum + (item.product.price * item.quantity));

  // Initialize cart from SharedPreferences
  Future<void> init() async {
    _isLoading = true;
    notifyListeners();
    
    await loadCart();
    
    _isLoading = false;
    notifyListeners();
  }

  void addItem(Product product) {
    final existingIndex = _items.indexWhere((item) => item.product.id == product.id);
    
    if (existingIndex >= 0) {
      _items[existingIndex].quantity++;
    } else {
      _items.add(CartItem(product: product));
    }
    saveCart();
    notifyListeners();
  }

  void removeItem(int productId) {
    _items.removeWhere((item) => item.product.id == productId);
    saveCart();
    notifyListeners();
  }

  void updateQuantity(int productId, int quantity) {
    final index = _items.indexWhere((item) => item.product.id == productId);
    if (index >= 0) {
      if (quantity <= 0) {
        _items.removeAt(index);
      } else {
        _items[index].quantity = quantity;
      }
      saveCart();
      notifyListeners();
    }
  }

  void clearCart() {
    _items.clear();
    saveCart();
    notifyListeners();
  }

  // Load cart from SharedPreferences
  Future<void> loadCart() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final cartJson = prefs.getString('cart_items');
      
      if (cartJson != null && cartJson.isNotEmpty) {
        final List<dynamic> cartData = json.decode(cartJson);
        _items = cartData.map((item) {
          // Reconstruct Product from stored data
          final productData = item['product'];
          final product = Product(
            id: productData['id'],
            name: productData['name'],
            description: productData['description'],
            price: productData['price'].toDouble(),
            image: productData['image'],
            category: productData['category'],
            rating: productData['rating'].toDouble(),
            inStock: productData['inStock'],
          );
          return CartItem(
            product: product,
            quantity: item['quantity'],
          );
        }).toList();
      }
    } catch (e) {
      // Handle migration from old format or corrupted data
      _items = [];
    }
  }

  // Save cart to SharedPreferences
  Future<void> saveCart() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final cartData = _items.map((item) => {
        'product': {
          'id': item.product.id,
          'name': item.product.name,
          'description': item.product.description,
          'price': item.product.price,
          'image': item.product.image,
          'category': item.product.category,
          'rating': item.product.rating,
          'inStock': item.product.inStock,
        },
        'quantity': item.quantity,
      }).toList();
      
      await prefs.setString('cart_items', json.encode(cartData));
    } catch (e) {
      // Handle save errors gracefully
      print('Error saving cart: $e');
    }
  }
}
