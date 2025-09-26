import '../services/mock_api.dart';

class ApiTest {
  // Test product loading functionality
  static Future<void> testProductLoading() async {
    print('🔄 Testing product loading...');
    
    try {
      final startTime = DateTime.now();
      final products = await ApiService.getProducts();
      final endTime = DateTime.now();
      final duration = endTime.difference(startTime);
      
      print('✅ Products loaded successfully!');
      print('📊 Loaded ${products.length} products');
      print('⏱️ Loading time: ${duration.inMilliseconds}ms');
      
      // Print first few products
      for (int i = 0; i < products.length && i < 3; i++) {
        final product = products[i];
        print('   ${i + 1}. ${product.name} - \$${product.price}');
      }
      
    } catch (e) {
      print('❌ Error loading products: $e');
    }
  }
  
  // Test category filtering
  static Future<void> testCategoryFiltering() async {
    print('🔄 Testing category filtering...');
    
    try {
      final fruits = await ApiService.getProductsByCategory('Fruits');
      print('✅ Found ${fruits.length} fruits');
      
      final dairy = await ApiService.getProductsByCategory('Dairy');
      print('✅ Found ${dairy.length} dairy products');
      
    } catch (e) {
      print('❌ Error filtering by category: $e');
    }
  }
  
  // Test search functionality
  static Future<void> testSearchFunctionality() async {
    print('🔄 Testing search functionality...');
    
    try {
      final bananaResults = await ApiService.searchProducts('banana');
      print('✅ Found ${bananaResults.length} results for "banana"');
      
      final milkResults = await ApiService.searchProducts('milk');
      print('✅ Found ${milkResults.length} results for "milk"');
      
    } catch (e) {
      print('❌ Error searching products: $e');
    }
  }
  
  // Run all tests
  static Future<void> runAllTests() async {
    print('🧪 Running API Tests...\n');
    
    await testProductLoading();
    print('');
    await testCategoryFiltering();
    print('');
    await testSearchFunctionality();
    print('');
    
    print('✅ All API tests completed!');
  }
}
