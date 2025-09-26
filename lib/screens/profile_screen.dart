import 'package:flutter/material.dart';
import 'package:smart_grocery_app/l10n/app_localizations.dart';
import '../services/session_service.dart';
import '../constants/routes.dart';
import '../models/user.dart';
import '../services/cart_service.dart';
import '../services/address_service.dart';
import '../services/favorites_service.dart';
import 'faq_screen.dart';
import 'chatbot_screen.dart';

class ProfileScreen extends StatefulWidget {
  final CartService cartService;
  final AddressService addressService;
  final FavoritesService favoritesService;

  ProfileScreen({
    required this.cartService,
    required this.addressService,
    required this.favoritesService,
  });

  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.profile, style: TextStyle(color: Colors.white)),
        backgroundColor: Color(0xFF2E7D32),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            _buildProfileHeader(),
            SizedBox(height: 24),
            _buildMenuItems(),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF4CAF50), Color(0xFF2E7D32)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 40,
            backgroundColor: Colors.white,
            child: Icon(
              Icons.person,
              size: 40,
              color: Color(0xFF2E7D32),
            ),
          ),
          SizedBox(height: 12),
            Text(
              UserSession.userName.isNotEmpty ? UserSession.userName : 'Guest User',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 4),
            Text(
              UserSession.userEmail.isNotEmpty ? UserSession.userEmail : 'guest@example.com',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),
          if (UserSession.userPhone.isNotEmpty) ...[
            SizedBox(height: 4),
            Text(
              UserSession.userPhone,
              style: TextStyle(
                color: Colors.white70,
                fontSize: 14,
              ),
            ),
          ],
          SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: BorderSide(color: Colors.white70),
              ),
              onPressed: _showEditProfileDialog,
              icon: Icon(Icons.edit, size: 18, color: Colors.white),
              label: Text(AppLocalizations.of(context)!.editProfile),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItems() {
    final menuItems = [
      {
        'icon': Icons.person_outline,
        'title': AppLocalizations.of(context)!.personalInformation,
        'subtitle': AppLocalizations.of(context)!.manageProfileDetails,
        'onTap': () => _showPersonalInfo(),
      },
      {
        'icon': Icons.location_on_outlined,
        'title': AppLocalizations.of(context)!.deliveryAddresses,
        'subtitle': AppLocalizations.of(context)!.manageDeliveryAddresses,
        'onTap': () => _showAddressManagement(),
      },
      {
        'icon': Icons.favorite_outline,
        'title': 'Favorites',
        'subtitle': 'Your favorite products',
        'onTap': () => _showFavorites(),
      },
      {
        'icon': Icons.shopping_bag_outlined,
        'title': AppLocalizations.of(context)!.orderHistory,
        'subtitle': AppLocalizations.of(context)!.viewPastOrders,
        'onTap': () => _showOrderHistory(),
      },
      {
        'icon': Icons.notifications_outlined,
        'title': AppLocalizations.of(context)!.notifications,
        'subtitle': AppLocalizations.of(context)!.manageNotifications,
        'onTap': () => _showNotifications(),
      },
      {
        'icon': Icons.help_outline,
        'title': AppLocalizations.of(context)!.helpSupport,
        'subtitle': AppLocalizations.of(context)!.getHelp,
        'onTap': () => _showHelpSupport(),
      },
      {
        'icon': Icons.logout,
        'title': AppLocalizations.of(context)!.logout,
        'subtitle': 'Sign out of your account',
        'onTap': () => _showLogoutDialog(),
      },
    ];

    return Column(
      children: menuItems.map((item) {
        return Card(
          margin: EdgeInsets.only(bottom: 8),
          child: ListTile(
            leading: Icon(
              item['icon'] as IconData,
              color: Color(0xFF2E7D32),
            ),
            title: Text(
              item['title'] as String,
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Text(item['subtitle'] as String),
            trailing: Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () => (item['onTap'] as VoidCallback)(),
          ),
        );
      }).toList(),
    );
  }

  void _showPersonalInfo() {
    _showEditProfileDialog();
  }

  void _showAddressManagement() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        final addresses = widget.addressService.addresses;
        return ListView(
          children: addresses.map((a) => RadioListTile<int>(
            value: a.id,
            groupValue: widget.addressService.selectedAddress?.id,
            onChanged: (val) {
              if (val != null) {
                widget.addressService.selectAddress(val);
                Navigator.pop(context);
                setState(() {});
              }
            },
            title: Text(a.title),
            subtitle: Text(a.fullAddress),
          )).toList(),
        );
      },
    );
  }

  void _showFavorites() {
    Navigator.pushNamed(context, AppRoutes.favorites, arguments: {
      'favoritesService': widget.favoritesService,
      'cartService': widget.cartService,
    });
  }

  void _showOrderHistory() {
    Navigator.pushNamed(context, AppRoutes.orderHistory);
  }

  void _showNotifications() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Notifications - Coming Soon!')),
    );
  }

  void _showHelpSupport() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.help_outline),
                title: Text('FAQs'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (_) => FAQScreen()));
                },
              ),
              ListTile(
                leading: Icon(Icons.chat_bubble_outline),
                title: Text('Chatbot'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (_) => ChatbotScreen()));
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppLocalizations.of(context)!.logout),
        content: Text(AppLocalizations.of(context)!.logoutConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(AppLocalizations.of(context)!.cancel),
          ),
          TextButton(
            onPressed: () async {
              await UserSession.logout();
              if (mounted) {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, AppRoutes.login);
              }
            },
            child: Text(AppLocalizations.of(context)!.logout),
          ),
        ],
      ),
    );
  }

  void _showEditProfileDialog() {
    final nameController = TextEditingController(text: UserSession.userName);
    final phoneController = TextEditingController(text: UserSession.userPhone);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(AppLocalizations.of(context)!.editProfile),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: AppLocalizations.of(context)!.name,
                ),
                textInputAction: TextInputAction.next,
              ),
              SizedBox(height: 12),
              TextField(
                controller: phoneController,
                decoration: InputDecoration(
                  labelText: AppLocalizations.of(context)!.phone,
                ),
                keyboardType: TextInputType.phone,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(AppLocalizations.of(context)!.cancel),
            ),
            TextButton(
              onPressed: () async {
                final name = nameController.text.trim();
                final phone = phoneController.text.trim();
                if (name.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Name cannot be empty')),
                  );
                  return;
                }
                final ok = await SessionService.updateUserNamePhone(name, phone);
                if (!mounted) return;
                Navigator.pop(context);
                if (ok) {
                  setState(() {});
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(AppLocalizations.of(context)!.profileUpdated)),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(AppLocalizations.of(context)!.profileUpdateFailed)),
                  );
                }
              },
              child: Text(AppLocalizations.of(context)!.save),
            ),
          ],
        );
      },
    );
  }
}
