// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Smart Grocery';

  @override
  String get welcomeBack => 'Welcome Back!';

  @override
  String get signInToContinue => 'Sign in to continue shopping';

  @override
  String get email => 'Email';

  @override
  String get pleaseEnterEmail => 'Please enter your email';

  @override
  String get pleaseEnterValidEmail => 'Please enter a valid email';

  @override
  String get password => 'Password';

  @override
  String get pleaseEnterPassword => 'Please enter your password';

  @override
  String get passwordTooShort => 'Password must be at least 6 characters';

  @override
  String get signIn => 'Sign In';

  @override
  String get dontHaveAccount => 'Don\'t have an account? ';

  @override
  String get signUp => 'Sign Up';

  @override
  String get continueAsGuest => 'Continue as Guest';

  @override
  String get loginFailed => 'Login failed. Please try again.';

  @override
  String get guestLoginFailed => 'Guest login failed. Please try again.';

  @override
  String get splashSubtitle => 'Fresh groceries delivered to your door';

  @override
  String get loadingProducts => 'Loading products...';

  @override
  String get failedToLoadProducts =>
      'Failed to load products. Please try again.';

  @override
  String get retry => 'Retry';

  @override
  String get featuredProducts => 'Featured Products';

  @override
  String get allProducts => 'All Products';

  @override
  String deliverTo(Object address) {
    return 'Deliver to: $address';
  }

  @override
  String get selectAddress => 'Select Address';

  @override
  String get tapToSelectAddress => 'Tap to select delivery address';

  @override
  String get freshGroceries => 'Fresh Groceries';

  @override
  String get deliveredToYourDoor => 'Delivered to Your Door';

  @override
  String get shopNow => 'Shop Now';

  @override
  String get browseProductsBelow => 'Browse our amazing products below!';

  @override
  String get deals => 'Deals';

  @override
  String get quickOrder => 'Quick Order';

  @override
  String get favorites => 'Favorites';

  @override
  String get support => 'Support';

  @override
  String productAddedToCart(Object productName) {
    return '$productName added to cart';
  }

  @override
  String get shoppingCart => 'Shopping Cart';

  @override
  String get cartEmpty => 'Your cart is empty';

  @override
  String get cartAddProducts => 'Add some products to get started';

  @override
  String get total => 'Total:';

  @override
  String get proceedToCheckout => 'Proceed to Checkout';

  @override
  String get checkoutComingSoon => 'Checkout functionality coming soon!';

  @override
  String get profile => 'Profile';

  @override
  String get personalInformation => 'Personal Information';

  @override
  String get manageProfileDetails => 'Manage your profile details';

  @override
  String get deliveryAddresses => 'Delivery Addresses';

  @override
  String get manageDeliveryAddresses => 'Manage your delivery addresses';

  @override
  String get orderHistory => 'Order History';

  @override
  String get viewPastOrders => 'View your past orders';

  @override
  String get notifications => 'Notifications';

  @override
  String get manageNotifications => 'Manage your notifications';

  @override
  String get helpSupport => 'Help & Support';

  @override
  String get getHelp => 'Get help and contact support';

  @override
  String get logout => 'Logout';

  @override
  String get logoutConfirm => 'Are you sure you want to logout?';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get editProfile => 'Edit Profile';

  @override
  String get name => 'Name';

  @override
  String get phone => 'Phone';

  @override
  String get profileUpdated => 'Profile updated';

  @override
  String get profileUpdateFailed => 'Failed to update profile';

  @override
  String get faqs => 'FAQs';

  @override
  String get faqLoadError => 'Sorry, we couldn\'t load FAQs right now.';

  @override
  String get faqCheckConnection =>
      'Please check your connection and try again.';

  @override
  String get noFaqs => 'No FAQs available at the moment.';

  @override
  String get chatbot => 'Chatbot';

  @override
  String get thinking => 'Thinking...';

  @override
  String get chatbotError =>
      'Sorry, I couldn\'t get a response. Please try again.';

  @override
  String get alerts => 'Alerts';

  @override
  String get alertsLoadError => 'Could not load alerts right now.';

  @override
  String get alertsCheckConnection =>
      'Please check your connection and try again.';

  @override
  String get noAlerts => 'No alerts right now.';
}
