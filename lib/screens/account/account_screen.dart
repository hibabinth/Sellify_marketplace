import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sellify_app/core/constants/app_strings.dart';
import 'package:sellify_app/providers/auth_provider1.dart';
import 'package:sellify_app/screens/account/my_order_screen.dart';
import 'package:sellify_app/screens/auth/login_screen1.dart';
import 'edit_profile_sceen.dart';
import 'wishlist_screen.dart';
import 'cart_screen.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final user = auth.user;

    final userName = user?.userMetadata?['full_name'] ?? 'User';
    final email = user?.email ?? '';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF002F34),
        title: const Text(
          AppStrings.account,
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          const SizedBox(height: 20),

          const CircleAvatar(
            radius: 45,
            backgroundColor: Color(0xFF002F34),
            child: Icon(Icons.person, size: 55, color: Colors.white),
          ),

          const SizedBox(height: 12),

          Text(
            userName,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 4),

          Text(
            email,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 30),

          _buildMenuItem(context, Icons.person, AppStrings.editProfile, () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const EditProfileScreen()),
            );
          }),

          _buildMenuItem(context, Icons.favorite, AppStrings.wishlist, () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const WishlistScreen()),
            );
          }),

          _buildMenuItem(context, Icons.shopping_cart, AppStrings.cart, () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CartScreen()),
            );
          }),

          _buildMenuItem(context, Icons.receipt_long, 'My Orders', () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const MyOrdersScreen()),
            );
          }),

          const Divider(height: 40, thickness: 1),

          _buildMenuItem(
            context,
            Icons.logout,
            AppStrings.logout,
            () => _handleLogout(context, auth),
            isDestructive: true,
          ),
        ],
      ),
    );
  }

  static Widget _buildMenuItem(
    BuildContext context,
    IconData icon,
    String title,
    VoidCallback onTap, {
    bool isDestructive = false,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: isDestructive ? Colors.red : const Color(0xFF002F34),
      ),
      title: Text(
        title,
        style: TextStyle(color: isDestructive ? Colors.red : Colors.black),
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }

  static Future<void> _handleLogout(
    BuildContext context,
    AuthProvider authProvider,
  ) async {
    final shouldLogout = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Logout', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (shouldLogout == true) {
      await authProvider.signOut();
      if (context.mounted) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => const LoginScreen()),
          (route) => false,
        );
      }
    }
  }
}
