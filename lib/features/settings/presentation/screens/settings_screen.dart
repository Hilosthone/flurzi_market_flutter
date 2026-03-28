import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';
import 'package:flurzi_market/routes/app_router.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("Settings", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 10),
        children: [
          _sectionHeader("Preferences"),
          _settingTile(
              Icons.dark_mode_outlined,
              "Dark Mode",
              Switch(
                  value: true,
                  activeColor: AppColors.primary,
                  onChanged: (v) {
                    // Logic for Theme Switching goes here
                  }
              )
          ),
          _settingTile(
              Icons.notifications_none_rounded,
              "Push Notifications",
              Switch(value: true, activeColor: AppColors.primary, onChanged: (v){})
          ),

          const Divider(height: 32, indent: 20, endIndent: 20),
          _sectionHeader("Legal & Support"),

          _settingTile(
            Icons.help_outline_rounded,
            "Help & Support Center",
            const Icon(Icons.chevron_right, size: 20),
            onTap: () => context.pushNamed(AppRouteNames.support),
          ),
          _settingTile(
            Icons.privacy_tip_outlined,
            "Privacy Policy",
            const Icon(Icons.chevron_right, size: 20),
            onTap: () => context.pushNamed(AppRouteNames.privacy),
          ),
          _settingTile(
            Icons.description_outlined,
            "Terms of Service",
            const Icon(Icons.chevron_right, size: 20),
            onTap: () => context.pushNamed(AppRouteNames.terms),
          ),
          _settingTile(
            Icons.gavel_outlined,
            "Community Guidelines",
            const Icon(Icons.chevron_right, size: 20),
            onTap: () => context.pushNamed(AppRouteNames.guidelines),
          ),

          const Divider(height: 32, indent: 20, endIndent: 20),
          _sectionHeader("Account Actions"),

          _settingTile(
            Icons.delete_forever_outlined,
            "Delete Account",
            null,
            color: Colors.orangeAccent,
            onTap: () {
              // Show a confirmation dialog before account deletion
            },
          ),
          _settingTile(
            Icons.logout_rounded,
            "Logout",
            null,
            color: Colors.redAccent,
            onTap: () => context.goNamed(AppRouteNames.welcome),
          ),

          const SizedBox(height: 40),
          const Center(
            child: Text(
              "Flurzi Market v1.0.0",
              style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w900,
          color: AppColors.primary,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _settingTile(
      IconData icon,
      String title,
      Widget? trailing, {
        Color? color,
        VoidCallback? onTap
      }) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: (color ?? AppColors.primary).withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: color ?? AppColors.primary, size: 22),
      ),
      title: Text(
          title,
          style: TextStyle(
            color: color ?? AppColors.textPrimary,
            fontWeight: FontWeight.w500,
            fontSize: 15,
          )
      ),
      trailing: trailing,
    );
  }
}