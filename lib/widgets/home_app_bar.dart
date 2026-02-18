import 'package:flutter/material.dart';
import 'package:sellify_app/core/constants/app_strings.dart';
import 'package:sellify_app/providers/auth_provider1.dart';
import 'package:sellify_app/screens/auth/login_screen1.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  final AuthProvider authProvider;

  const HomeAppBar({Key? key, required this.authProvider}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final user = authProvider.user;

    return AppBar(
      backgroundColor: const Color(0xFF002F34),
      elevation: 0,
      title: const Text(
        AppLogo.sellify,
        style: TextStyle(
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
      actions: [
        if (user?.email != null)
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Text(
                user!.email!.split('@')[0],
                style: const TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ),
          ),
        IconButton(
          icon: const Icon(Icons.notifications_outlined, color: Colors.white),
          onPressed: () {},
        ),
        PopupMenuButton<String>(
          icon: const Icon(Icons.more_vert, color: Colors.white),
          onSelected: (value) => _handleMenuSelection(context, value),
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: 'logout',
              child: Row(
                children: [
                  Icon(Icons.logout, size: 20),
                  SizedBox(width: 8),
                  Text(AppStrings.logout),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Future<void> _handleMenuSelection(BuildContext context, String value) async {
    if (value == 'logout') {
      await authProvider.signOut();
      if (context.mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const LoginScreen()),
        );
      }
    }
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
