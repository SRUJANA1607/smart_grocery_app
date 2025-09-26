import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/product.dart';
import '../services/mock_api.dart';

class FavoritesService extends ChangeNotifier {
  List<int> _favoriteIds = [];
  bool _isLoading = false;

  List<int> get favoriteIds => _favoriteIds;
  bool get isLoading => _isLoading;

  // Initialize favorites from SharedPreferences
  Future<void> init() async {
    _isLoading = true;
    notifyListeners();
    
    await loadFavorites();
    
    _isLoading = false;
    notifyListeners();
  }

  bool isFavorite(int productId) {
    return _favoriteIds.contains(productId);
  }

  void toggleFavorite(Product product) {
    if (isFavorite(product.id)) {
      _favoriteIds.remove(product.id);
    } else {
      _favoriteIds.add(product.id);
    }
    saveFavorites();
    notifyListeners();
  }

  // Load favorites from SharedPreferences
  Future<void> loadFavorites() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final favoritesJson = prefs.getString('favorite_ids');
      
      if (favoritesJson != null && favoritesJson.isNotEmpty) {
        final List<dynamic> favoriteData = json.decode(favoritesJson);
        _favoriteIds = favoriteData.cast<int>();
      }
    } catch (e) {
      // Handle migration from old format or corrupted data
      _favoriteIds = [];
    }
  }

  // Save favorites to SharedPreferences
  Future<void> saveFavorites() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('favorite_ids', json.encode(_favoriteIds));
    } catch (e) {
      // Handle save errors gracefully
      print('Error saving favorites: $e');
    }
  }

  // Get favorite products (for backwards compatibility)
  List<Product> get favorites {
    // This would need to be populated from the API service
    // For now, return empty list to maintain compatibility
    return [];
  }
}
