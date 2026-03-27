import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';

class GlobalDrawer extends StatelessWidget {
  const GlobalDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.background,
      child: Column(
        children: [
          // User Profile Header
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(color: AppColors.surface),
            currentAccountPicture: const CircleAvatar(
              backgroundColor: AppColors.primary,
              child: Icon(Icons.person, color: Colors.white, size: 40),
            ),
            accountName: const Text(
              "Hilosthone Sulyman",
              style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.textPrimary),
            ),
            accountEmail: const Text(
              "developer@flurzi.com",
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ),

          // Mode Switching Section
          _drawerSectionTitle("Switch Mode"),
          _drawerItem(
            icon: Icons.shopping_bag_outlined,
            label: "Buyer Mode",
            color: AppColors.primary,
            onTap: () => context.go('/buyer-home'),
          ),
          _drawerItem(
            icon: Icons.storefront_outlined,
            label: "Seller Mode",
            color: AppColors.success,
            onTap: () => context.go('/seller-home'),
          ),
          _drawerItem(
            icon: Icons.school_outlined,
            label: "Learning Mode",
            color: AppColors.secondary,
            onTap: () => context.go('/learning-home'),
          ),

          const Divider(color: AppColors.surface, height: 40),

          // General Actions
          _drawerSectionTitle("Account"),
          _drawerItem(
            icon: Icons.person_outline,
            label: "My Profile",
            onTap: () {},
          ),
          _drawerItem(
            icon: Icons.notifications_none_outlined,
            label: "Notifications",
            onTap: () {},
          ),
          _drawerItem(
            icon: Icons.settings_outlined,
            label: "Settings",
            onTap: () {},
          ),

          const Spacer(),

          // Logout
          _drawerItem(
            icon: Icons.logout_rounded,
            label: "Logout",
            color: AppColors.error,
            onTap: () => context.go('/welcome'),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _drawerSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title.toUpperCase(),
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: AppColors.textSecondary,
            letterSpacing: 1.2,
          ),
        ),
      ),
    );
  }

  Widget _drawerItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    Color? color,
  }) {
    return ListTile(
      leading: Icon(icon, color: color ?? AppColors.textPrimary),
      title: Text(
        label,
        style: TextStyle(
          color: color ?? AppColors.textPrimary,
          fontWeight: FontWeight.w500,
        ),
      ),
      onTap: onTap,
    );
  }
}