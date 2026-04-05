import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';
import 'package:flurzi_market/routes/app_router.dart';
import 'package:flurzi_market/core/common_widgets/loading_overlay.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isLoading = false;
  String _loadingMessage = "SYNCING_IDENTITY";

  // 🏛️ Secure Action Handshake (For TODOs and Settings)
  Future<void> _handleAction(String message, {VoidCallback? onComplete}) async {
    setState(() {
      _isLoading = true;
      _loadingMessage = message.toUpperCase();
    });

    HapticFeedback.mediumImpact();
    await Future.delayed(const Duration(milliseconds: 1200));

    if (mounted) {
      setState(() => _isLoading = false);
      if (onComplete != null) onComplete();
    }
  }

  void _handleLogout(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog( // 🏛️ Rename this to avoid conflict
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Icon(Icons.logout_rounded, color: Colors.redAccent, size: 40),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("Sign Out?", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18)),
            const SizedBox(height: 12),
            Text(
              "Are you sure you want to sign out of your account? You will need to log in again to access your orders.",
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary.withOpacity(0.8), fontSize: 14),
            ),
          ],
        ),
        actions: [
          Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: () => Navigator.pop(dialogContext), // 🏛️ Use dialogContext
                  child: const Text("Cancel", style: TextStyle(color: AppColors.textSecondary, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () async {
                    // 1. Close the dialog immediately
                    Navigator.pop(dialogContext);

                    // 2. Start the loader on the Profile Screen
                    setState(() {
                      _isLoading = true;
                      _loadingMessage = "PURGING_SESSION_DATA";
                    });

                    HapticFeedback.heavyImpact();

                    // 3. Simulated delay for the "Elite" feel
                    await Future.delayed(const Duration(seconds: 2));

                    if (mounted) {
                      setState(() => _isLoading = false);

                      // 4. Navigate using the ORIGINAL screen context
                      // This context is valid and attached to the widget tree
                      context.goNamed(AppRouteNames.welcome);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text("Logout", style: TextStyle(fontWeight: FontWeight.bold)),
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
    return Stack(
      children: [
        Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            title: const Text(
              "MY ACCOUNT",
              style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13, letterSpacing: 2.0),
            ),
            backgroundColor: Colors.transparent,
            elevation: 0,
            centerTitle: true,
            actions: [
              IconButton(
                icon: const Icon(Icons.settings_outlined, color: AppColors.primary),
                onPressed: () => _handleAction("ACCESSING_SYSTEM_PROTOCOLS",
                    onComplete: () => context.pushNamed(AppRouteNames.settings)),
              ),
            ],
          ),
          body: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                const SizedBox(height: 20),
                _buildProfileHeader(),
                const SizedBox(height: 32),

                // --- 🏛️ SECTION: ACCOUNT OVERVIEW (TODOs Preserved) ---
                _buildInfoSection("Account Overview", [
                  _profileTile(Icons.shopping_bag_outlined, "Order History", "Track & view past orders",
                      onTap: () => _handleAction("DECRYPTING_ORDER_VAULT") // TODO: Navigate to Orders
                  ),
                  _profileTile(Icons.favorite_border_rounded, "My Wishlist", "Items you've saved",
                      onTap: () => _handleAction("SYNCING_SAVED_ASSETS") // TODO: Navigate to Wishlist
                  ),
                  _profileTile(Icons.account_balance_wallet_outlined, "Payment Methods", "Manage cards & accounts",
                      onTap: () => _handleAction("SECURE_WALLET_HANDSHAKE") // TODO: Navigate to Payments
                  ),
                ]),

                const SizedBox(height: 24),

                _buildInfoSection("Support & Legal", [
                  _profileTile(
                    Icons.help_outline_rounded,
                    "Help Center",
                    "FAQs & Customer Support",
                    onTap: () => _handleAction("CONNECTING_SUPPORT_HUB",
                        onComplete: () => context.pushNamed(AppRouteNames.support)),
                  ),
                  _profileTile(
                    Icons.logout_rounded,
                    "Sign Out",
                    "Securely log out",
                    color: Colors.redAccent,
                    onTap: () => _handleLogout(context),
                  ),
                ]),

                const SizedBox(height: 40),
                Text(
                  "APP VERSION 1.0.2",
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: AppColors.textSecondary.withOpacity(0.3), letterSpacing: 2.0),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
        if (_isLoading) FlurziOverlay(message: _loadingMessage),
      ],
    );
  }

  // Design Helpers remain strictly unchanged
  Widget _buildProfileHeader() {
    return Column(
      children: [
        Center(
          child: CircleAvatar(
            radius: 55,
            backgroundColor: AppColors.primary.withOpacity(0.1),
            child: const Icon(Icons.person_outline_rounded, size: 50, color: AppColors.primary),
          ),
        ),
        const SizedBox(height: 16),
        const Text("Customer Name", style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AppColors.textPrimary)),
        const SizedBox(height: 4),
        Text("customer.email@example.com", style: TextStyle(fontSize: 14, color: AppColors.textSecondary.withOpacity(0.8))),
      ],
    );
  }

  Widget _buildInfoSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 10),
          child: Text(title.toUpperCase(), style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: AppColors.textSecondary.withOpacity(0.6), letterSpacing: 1.2)),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.divider.withOpacity(0.5))),
          child: Column(children: children),
        ),
      ],
    );
  }

  Widget _profileTile(IconData icon, String title, String subtitle, {Color? color, VoidCallback? onTap}) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(color: (color ?? AppColors.primary).withOpacity(0.06), borderRadius: BorderRadius.circular(12)),
        child: Icon(icon, color: color ?? AppColors.primary, size: 22),
      ),
      title: Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
      subtitle: Text(subtitle, style: TextStyle(fontSize: 12, color: AppColors.textSecondary.withOpacity(0.7))),
      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: AppColors.divider),
    );
  }
}