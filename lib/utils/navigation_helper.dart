import 'package:flutter/material.dart';
import '../constants/routes.dart';

class NavigationHelper {
  static void navigateToSplash(BuildContext context) {
    Navigator.pushReplacementNamed(context, AppRoutes.splash);
  }

  static void navigateToLogin(BuildContext context) {
    Navigator.pushReplacementNamed(context, AppRoutes.login);
  }

  static void navigateToMain(BuildContext context) {
    Navigator.pushReplacementNamed(context, AppRoutes.main);
  }

  static void navigateToHome(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.home);
  }

  static void navigateToCart(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.cart);
  }

  static void navigateToProfile(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.profile);
  }

  static void navigateBack(BuildContext context) {
    Navigator.pop(context);
  }

  static void navigateBackToRoot(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.main,
      (route) => false,
    );
  }
}
