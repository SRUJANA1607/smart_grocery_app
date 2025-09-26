import 'package:shared_preferences/shared_preferences.dart';

// User Session Manager
class UserSession {
  static bool _isLoggedIn = false;
  static String _userName = '';
  static String _userEmail = '';
  static String _userId = '';
  static String _userPhone = '';
  static String _selectedAddress = '';

  static bool get isLoggedIn => _isLoggedIn;
  static String get userName => _userName;
  static String get userEmail => _userEmail;
  static String get userId => _userId;
  static String get userPhone => _userPhone;
  static String get selectedAddress => _selectedAddress;

  // Initialize session from SharedPreferences
  static Future<void> initializeSession() async {
    final prefs = await SharedPreferences.getInstance();
    _isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    _userName = prefs.getString('userName') ?? '';
    _userEmail = prefs.getString('userEmail') ?? '';
    _userId = prefs.getString('userId') ?? '';
    _userPhone = prefs.getString('userPhone') ?? '';
    _selectedAddress = prefs.getString('selectedAddress') ?? '';
  }

  // Login and save to SharedPreferences
  static Future<void> login(String name, String email, {String? userId}) async {
    final prefs = await SharedPreferences.getInstance();
    final generatedUserId = userId ?? DateTime.now().millisecondsSinceEpoch.toString();
    
    await prefs.setBool('isLoggedIn', true);
    await prefs.setString('userName', name);
    await prefs.setString('userEmail', email);
    await prefs.setString('userId', generatedUserId);
    await prefs.setString('userPhone', _userPhone);
    
    _isLoggedIn = true;
    _userName = name;
    _userEmail = email;
    _userId = generatedUserId;
    _userPhone = prefs.getString('userPhone') ?? '';
  }

  // Logout and clear SharedPreferences
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('isLoggedIn');
    await prefs.remove('userName');
    await prefs.remove('userEmail');
    await prefs.remove('userId');
    await prefs.remove('userPhone');
    await prefs.remove('selectedAddress');
    
    _isLoggedIn = false;
    _userName = '';
    _userEmail = '';
    _userId = '';
    _userPhone = '';
    _selectedAddress = '';
  }

  // Set selected address and save to SharedPreferences
  static Future<void> setSelectedAddress(String address) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('selectedAddress', address);
    _selectedAddress = address;
  }

  // Check if session exists in SharedPreferences
  static Future<bool> hasValidSession() async {
    final prefs = await SharedPreferences.getInstance();
    final isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    final userName = prefs.getString('userName') ?? '';
    final userEmail = prefs.getString('userEmail') ?? '';
    
    return isLoggedIn && userName.isNotEmpty && userEmail.isNotEmpty;
  }
}

// Address Model
class Address {
  final int id;
  final String title;
  final String fullAddress;
  final String type;
  bool isSelected;

  Address({
    required this.id,
    required this.title,
    required this.fullAddress,
    required this.type,
    this.isSelected = false,
  });
}
