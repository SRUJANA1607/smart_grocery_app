import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class PersistenceTest {
  // Test cart persistence
  static Future<void> testCartPersistence() async {
    final prefs = await SharedPreferences.getInstance();
    
    // Test data
    final testCartData = [
      {
        'product': {
          'id': 1,
          'name': 'Test Product',
          'description': 'Test Description',
          'price': 9.99,
          'image': 'assets/images/test.jpg',
          'category': 'Test',
          'rating': 4.5,
          'inStock': true,
        },
        'quantity': 2,
      }
    ];
    
    // Save test data
    await prefs.setString('cart_items', json.encode(testCartData));
    print('✅ Cart test data saved');
    
    // Read back
    final savedData = prefs.getString('cart_items');
    if (savedData != null) {
      final decoded = json.decode(savedData);
      print('✅ Cart test data loaded: ${decoded.length} items');
    }
  }
  
  // Test favorites persistence
  static Future<void> testFavoritesPersistence() async {
    final prefs = await SharedPreferences.getInstance();
    
    // Test data
    final testFavorites = [1, 2, 3, 5, 8];
    
    // Save test data
    await prefs.setString('favorite_ids', json.encode(testFavorites));
    print('✅ Favorites test data saved');
    
    // Read back
    final savedData = prefs.getString('favorite_ids');
    if (savedData != null) {
      final decoded = json.decode(savedData);
      print('✅ Favorites test data loaded: ${decoded.length} favorites');
    }
  }
  
  // Clear all test data
  static Future<void> clearTestData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('cart_items');
    await prefs.remove('favorite_ids');
    print('✅ Test data cleared');
  }
  
  // Check if data exists
  static Future<bool> hasCartData() async {
    final prefs = await SharedPreferences.getInstance();
    final cartData = prefs.getString('cart_items');
    return cartData != null && cartData.isNotEmpty;
  }
  
  static Future<bool> hasFavoritesData() async {
    final prefs = await SharedPreferences.getInstance();
    final favoritesData = prefs.getString('favorite_ids');
    return favoritesData != null && favoritesData.isNotEmpty;
  }
}
