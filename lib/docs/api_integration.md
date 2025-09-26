# API Integration Documentation

## Overview
The HomeScreen now fetches products asynchronously from the MockApiService instead of using hardcoded data, providing a more realistic app experience with loading states and error handling.

## Implementation Details

### MockApiService Updates

#### Enhanced getProducts() Method
- **Delay Simulation**: 1.5 seconds to simulate real network latency
- **Async Operation**: Returns `Future<List<Product>>`
- **Error Handling**: Graceful handling of potential failures

```dart
static Future<List<Product>> getProducts() async {
  // Simulate network delay
  await Future.delayed(Duration(seconds: 1, milliseconds: 500));
  return _products;
}
```

#### Available API Methods
- `getProducts()` - Get all products with 1.5s delay
- `getProductsByCategory(category)` - Filter by category with 300ms delay
- `searchProducts(query)` - Search products with 300ms delay
- `getCategories()` - Get available categories (synchronous)

### HomeScreen Updates

#### Loading States
- **`_isLoading`** - Boolean flag for loading state
- **`_hasError`** - Boolean flag for error state
- **`_errorMessage`** - String containing error details

#### Enhanced UI States

##### Loading State
```dart
Center(
  child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      CircularProgressIndicator(
        valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF2E7D32)),
      ),
      SizedBox(height: 16),
      Text('Loading products...'),
    ],
  ),
)
```

##### Error State
```dart
Center(
  child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Icon(Icons.error_outline, size: 64, color: Colors.grey[400]),
      SizedBox(height: 16),
      Text(_errorMessage),
      SizedBox(height: 16),
      ElevatedButton(
        onPressed: _loadProducts,
        child: Text('Retry'),
      ),
    ],
  ),
)
```

##### Success State
- Shows product grid with featured products
- Includes pull-to-refresh functionality
- Maintains existing UI layout

#### Error Handling
- **Try-catch blocks** around API calls
- **User-friendly error messages**
- **Retry functionality** for failed requests
- **Graceful degradation** on errors

## Data Flow

### Product Loading Flow
```
HomeScreen.initState() → _loadProducts() → ApiService.getProducts() → Update UI
```

### Error Handling Flow
```
API Call Fails → Catch Exception → Set Error State → Show Error UI → User Clicks Retry
```

## User Experience

### Loading Experience
1. **App Launch** → Shows loading spinner with "Loading products..." text
2. **Network Delay** → 1.5 second realistic delay simulation
3. **Success** → Products appear with smooth animation
4. **Error** → Friendly error message with retry button

### Error Recovery
1. **Network Error** → Shows error icon and message
2. **Retry Button** → Allows user to attempt loading again
3. **Pull to Refresh** → Swipe down to reload products
4. **Graceful Fallback** → App remains functional even with errors

## Testing

### Manual Testing Steps
1. **Launch App** → Verify loading spinner appears
2. **Wait 1.5s** → Verify products load successfully
3. **Test Error** → Simulate network failure (if possible)
4. **Test Retry** → Verify retry button works
5. **Test Refresh** → Pull down to refresh products

### Test Utility
Located in `lib/utils/api_test.dart`:
- `testProductLoading()` - Test basic product loading
- `testCategoryFiltering()` - Test category filtering
- `testSearchFunctionality()` - Test search functionality
- `runAllTests()` - Run all API tests

## Performance Considerations

### Loading Performance
- **Realistic Delays** - 1.5s simulates real network conditions
- **Non-blocking UI** - Loading states prevent UI freezing
- **Efficient Updates** - Only rebuilds necessary widgets

### Error Performance
- **Fast Error Detection** - Immediate error state updates
- **Quick Retry** - Fast retry mechanism
- **Minimal Rebuilds** - Efficient state management

## Future Enhancements

### Potential Improvements
1. **Caching** - Cache products for offline access
2. **Pagination** - Load products in batches
3. **Real API** - Replace mock service with real backend
4. **Image Loading** - Lazy load product images
5. **Analytics** - Track loading times and errors

### API Enhancements
1. **Authentication** - Add user authentication
2. **Rate Limiting** - Implement API rate limiting
3. **Retry Logic** - Automatic retry with exponential backoff
4. **Offline Support** - Cache data for offline use
5. **Real-time Updates** - WebSocket integration

## Troubleshooting

### Common Issues
1. **Loading Never Ends** - Check API service implementation
2. **Products Not Showing** - Verify product data structure
3. **Error State Stuck** - Check error handling logic
4. **Slow Loading** - Adjust delay simulation

### Debug Information
- Console logging for API calls
- Loading state indicators
- Error message display
- Test utilities for verification

## Code Structure

### Files Modified
- `lib/services/mock_api.dart` - Enhanced API service
- `lib/screens/home_screen.dart` - Updated with async loading
- `lib/utils/api_test.dart` - Test utilities
- `lib/docs/api_integration.md` - This documentation

### Key Components
- **MockApiService** - Handles product data and API simulation
- **HomeScreen** - Manages loading states and error handling
- **ProductCard** - Displays individual products
- **Loading States** - Provides user feedback during operations

## Best Practices

### Loading States
1. **Always show loading** - Never leave users guessing
2. **Provide feedback** - Use spinners and progress indicators
3. **Handle errors gracefully** - Show meaningful error messages
4. **Allow retry** - Give users control over failed operations

### API Integration
1. **Simulate real conditions** - Use realistic delays
2. **Handle all cases** - Success, loading, and error states
3. **Provide fallbacks** - Graceful degradation on failures
4. **Test thoroughly** - Verify all scenarios work correctly
