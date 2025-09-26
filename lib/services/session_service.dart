import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';

class SessionService {
  static const String _isLoggedInKey = 'isLoggedIn';
  static const String _userNameKey = 'userName';
  static const String _userEmailKey = 'userEmail';
  static const String _userIdKey = 'userId';
  static const String _userPhoneKey = 'userPhone';
  static const String _selectedAddressKey = 'selectedAddress';

  // Initialize session from SharedPreferences
  static Future<void> initializeSession() async {
    await UserSession.initializeSession();
  }

  // Check if user has a valid session
  static Future<bool> hasValidSession() async {
    return await UserSession.hasValidSession();
  }

  // Login user and save session
  static Future<bool> loginUser(String name, String email, {String? userId}) async {
    try {
      await UserSession.login(name, email, userId: userId);
      return true;
    } catch (e) {
      return false;
    }
  }

  // Logout user and clear session
  static Future<bool> logoutUser() async {
    try {
      await UserSession.logout();
      return true;
    } catch (e) {
      return false;
    }
  }

  // Update user profile
  static Future<bool> updateUserProfile(String name, String email) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_userNameKey, name);
      await prefs.setString(_userEmailKey, email);
      
      // Re-initialize session to update in-memory values
      await UserSession.initializeSession();
      
      return true;
    } catch (e) {
      return false;
    }
  }

  // Update user name and phone
  static Future<bool> updateUserNamePhone(String name, String phone) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_userNameKey, name);
      await prefs.setString(_userPhoneKey, phone);

      await UserSession.initializeSession();
      return true;
    } catch (e) {
      return false;
    }
  }

  // Get session data
  static Map<String, dynamic> getSessionData() {
    return {
      'isLoggedIn': UserSession.isLoggedIn,
      'userName': UserSession.userName,
      'userEmail': UserSession.userEmail,
      'userId': UserSession.userId,
      'userPhone': UserSession.userPhone,
      'selectedAddress': UserSession.selectedAddress,
    };
  }

  // Clear all session data
  static Future<void> clearAllData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
