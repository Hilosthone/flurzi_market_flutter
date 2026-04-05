import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';
import 'package:flurzi_market/routes/app_router.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _darkMode = false;
  bool _notifications = true;
  bool _biometricEnabled = true;

  // 🏛️ ELITE LOGOUT DIALOG
  void _showLogoutConfirmation(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false, // Force intentional choice
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        title: const Icon(
          Icons.logout_rounded,
          color: Colors.redAccent,
          size: 40,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "Confirm Session Termination",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 18,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              "Are you sure you want to log out? You will need to re-authenticate to access your workspace.",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textSecondary.withOpacity(0.8),
                fontSize: 14,
                height: 1.5,
              ),
            ),
          ],
        ),
        actionsPadding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        actions: [
          Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    "Cancel",
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    context.goNamed(AppRouteNames.signIn);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    "Logout",
                    style: TextStyle(fontWeight: FontWeight.w900),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          "SYSTEM PREFERENCES",
          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13, letterSpacing: 2.0),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => context.pop(),
        ),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        children: [
          _sectionHeader("Experience & Interface"),
          _buildSettingsGroup([
            _settingTile(
              icon: Icons.dark_mode_rounded,
              title: "Dark Appearance",
              trailing: _buildSwitch(_darkMode, (v) => setState(() => _darkMode = v)),
            ),
            _settingTile(
              icon: Icons.notifications_active_rounded,
              title: "Smart Notifications",
              trailing: _buildSwitch(_notifications, (v) => setState(() => _notifications = v)),
            ),
            _settingTile(
              icon: Icons.fingerprint_rounded,
              title: "Biometric Authentication",
              trailing: _buildSwitch(_biometricEnabled, (v) => setState(() => _biometricEnabled = v)),
            ),
          ]),

          const SizedBox(height: 24),

          _sectionHeader("Governance & Support"),
          _buildSettingsGroup([
            _settingTile(
              icon: Icons.auto_awesome_motion_rounded,
              title: "Help & Concierge Center",
              onTap: () => context.pushNamed(AppRouteNames.support),
            ),
            _settingTile(
              icon: Icons.verified_user_rounded,
              title: "Privacy Protocol",
              onTap: () => context.pushNamed(AppRouteNames.privacy),
            ),
            _settingTile(
              icon: Icons.description_rounded,
              title: "Terms of Engagement",
              onTap: () => context.pushNamed(AppRouteNames.terms),
            ),
          ]),

          const SizedBox(height: 24),

          _sectionHeader("Critical Actions"),
          _buildSettingsGroup([
            _settingTile(
              icon: Icons.no_accounts_rounded,
              title: "Deactivate Account",
              color: Colors.orangeAccent.shade700,
              onTap: () => _showDeleteConfirmation(context),
            ),
            _settingTile(
              icon: Icons.power_settings_new_rounded,
              title: "Secure Logout",
              color: Colors.redAccent,
              onTap: () => _showLogoutConfirmation(context), // 🏛️ Now triggers confirmation
            ),
          ]),

          const SizedBox(height: 48),

          Center(
            child: Column(
              children: [
                Text(
                  "FLURZI X ECOSYSTEM",
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    color: AppColors.textPrimary.withOpacity(0.8),
                    letterSpacing: 3.0,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "Version 1.0.2-Stable • Build 2026.03",
                  style: TextStyle(
                    fontSize: 11,
                    color: AppColors.textSecondary.withOpacity(0.5),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  // --- 🏛️ SHARED BUILDERS ---

  Widget _buildSettingsGroup(List<Widget> tiles) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.divider.withOpacity(0.5)),
      ),
      child: Column(children: tiles),
    );
  }

  Widget _buildSwitch(bool value, ValueChanged<bool> onChanged) {
    return Transform.scale(
      scale: 0.8,
      child: Switch.adaptive(
        value: value,
        activeColor: AppColors.primary,
        onChanged: onChanged,
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w900,
          color: AppColors.textSecondary.withOpacity(0.5),
          letterSpacing: 1.8,
        ),
      ),
    );
  }

  Widget _settingTile({
    required IconData icon,
    required String title,
    Widget? trailing,
    Color? color,
    VoidCallback? onTap,
  }) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: (color ?? AppColors.primary).withOpacity(0.06),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Icon(icon, color: color ?? AppColors.primary, size: 20),
      ),
      title: Text(
        title,
        style: TextStyle(
          color: color ?? AppColors.textPrimary,
          fontWeight: FontWeight.w600,
          fontSize: 14,
        ),
      ),
      trailing: trailing ?? const Icon(Icons.arrow_forward_ios_rounded, size: 12, color: AppColors.divider),
    );
  }

  void _showDeleteConfirmation(BuildContext context) {
    // Logic for delete remains consistent with elite standards
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.background,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text("Delete Account?", style: TextStyle(fontWeight: FontWeight.w900)),
        content: const Text(
          "This action is irreversible. All your marketplace data, engineering logs, and credentials will be permanently purged from our servers.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel", style: TextStyle(color: AppColors.textSecondary)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text("Purge Data", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}