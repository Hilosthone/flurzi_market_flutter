import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';
import 'package:flurzi_market/routes/app_router.dart';

class SellerShopTab extends StatefulWidget {
  const SellerShopTab({super.key});

  @override
  State<SellerShopTab> createState() => _SellerShopTabState();
}

class _SellerShopTabState extends State<SellerShopTab> {
  bool _isHolidayMode = false;

  // 🏛️ Logic: Unified Logout Flow
  void _handleLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Sign Out", style: TextStyle(fontWeight: FontWeight.w900)),
        content: const Text("Are you sure you want to log out of your merchant account?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel", style: TextStyle(color: AppColors.textSecondary)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              context.goNamed(AppRouteNames.signIn);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text("Logout", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  // 🏛️ Logic: Deactivation Dialog
  void _handleDeactivation() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10))),
            const SizedBox(height: 20),
            const Icon(Icons.warning_amber_rounded, color: Colors.red, size: 48),
            const SizedBox(height: 16),
            const Text("Deactivate Store?", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            const Text(
              "This action will hide all your listings and pause your merchant activities. You can reach out to support to reactivate later.",
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text("Confirm Deactivation", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 12),
            TextButton(onPressed: () => Navigator.pop(context), child: const Text("Go Back")),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildShopProfileHeader(),
          const SizedBox(height: 32),

          _sectionHeader("Shop Management"),
          const SizedBox(height: 12),
          _settingsTile(title: "Store Customization", subtitle: "Logo, banners, and theme", icon: Icons.palette_outlined),
          _settingsTile(title: "Shipping & Logistics", subtitle: "Delivery zones and rates", icon: Icons.local_shipping_outlined),
          _settingsTile(title: "Payout Settings", subtitle: "Bank accounts and schedules", icon: Icons.account_balance_outlined),
          _settingsTile(title: "Merchant Verification", subtitle: "KYC and business documents", icon: Icons.verified_user_outlined),

          const SizedBox(height: 32),
          _sectionHeader("Account Controls"),
          const SizedBox(height: 12),
          _settingsTile(
            title: "Holiday Mode",
            subtitle: "Pause store visibility",
            icon: Icons.beach_access_outlined,
            trailing: Switch.adaptive(
              value: _isHolidayMode,
              activeColor: AppColors.primary,
              onChanged: (v) => setState(() => _isHolidayMode = v),
            ),
          ),
          _settingsTile(
            title: "Deactivate Store",
            subtitle: "Pause merchant account",
            icon: Icons.no_accounts_outlined,
            isDestructive: true,
            onTap: _handleDeactivation,
          ),
          _settingsTile(
            title: "Sign Out",
            subtitle: "Terminate current session",
            icon: Icons.logout_rounded,
            onTap: () => _handleLogout(context),
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildShopProfileHeader() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppColors.divider.withOpacity(0.5)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 20, offset: const Offset(0, 10))],
      ),
      child: Column(
        children: [
          _buildAvatar(),
          const SizedBox(height: 16),
          const Text("Elite Tech Store", style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
          const Text("Verified Merchant • Joined 2026", style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
          const SizedBox(height: 24),
          _buildStatRow(),
          const SizedBox(height: 24),
          _buildActionButton(),
        ],
      ),
    );
  }

  Widget _buildAvatar() {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        CircleAvatar(
          radius: 40,
          backgroundColor: AppColors.primary.withOpacity(0.1),
          child: const Icon(Icons.storefront_rounded, size: 35, color: AppColors.primary),
        ),
        const CircleAvatar(
          radius: 12,
          backgroundColor: Colors.blue,
          child: Icon(Icons.check, size: 14, color: Colors.white),
        ),
      ],
    );
  }

  Widget _buildStatRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _statItem("4.8", "Rating"),
        _statItem("1.2k", "Sales"),
        _statItem("98%", "Response"),
      ],
    );
  }

  Widget _statItem(String val, String label) {
    return Column(
      children: [
        Text(val, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
        Text(label, style: const TextStyle(color: AppColors.textSecondary, fontSize: 11)),
      ],
    );
  }

  Widget _buildActionButton() {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: () {},
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
        child: const Text("Preview Public Storefront", style: TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Text(
      title.toUpperCase(),
      style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: AppColors.primary, letterSpacing: 1.2),
    );
  }

  Widget _settingsTile({
    required String title,
    required String subtitle,
    required IconData icon,
    Widget? trailing,
    bool isDestructive = false,
    VoidCallback? onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider.withOpacity(0.3)),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, color: isDestructive ? Colors.red : AppColors.primary),
        title: Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: isDestructive ? Colors.red : AppColors.textPrimary)),
        subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
        trailing: trailing ?? const Icon(Icons.chevron_right, size: 18),
      ),
    );
  }
}