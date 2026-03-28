import 'package:flutter/material.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';

class SellerShopTab extends StatefulWidget {
  const SellerShopTab({super.key});

  @override
  State<SellerShopTab> createState() => _SellerShopTabState();
}

class _SellerShopTabState extends State<SellerShopTab> {
  bool _isHolidayMode = false;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Store Profile Header
          _buildShopProfileHeader(),

          const SizedBox(height: 32),

          // 2. Management Section
          _buildSectionLabel("Shop Management"),
          const SizedBox(height: 12),

          _settingsTile(
            title: "Store Customization",
            subtitle: "Edit logo, banners, and store colors",
            icon: Icons.palette_outlined,
            onTap: () {
              // TODO: Navigate to customization screen
            },
          ),
          _settingsTile(
            title: "Shipping & Logistics",
            subtitle: "Manage delivery zones and rates",
            icon: Icons.local_shipping_outlined,
            onTap: () {},
          ),
          _settingsTile(
            title: "Payout Settings",
            subtitle: "Manage bank accounts and schedules",
            icon: Icons.account_balance_outlined,
            onTap: () {},
          ),
          _settingsTile(
            title: "Merchant Verification",
            subtitle: "Update business KYC and documents",
            icon: Icons.verified_user_outlined,
            onTap: () {},
          ),

          const SizedBox(height: 32),

          // 3. Status Section
          _buildSectionLabel("Account Status"),
          const SizedBox(height: 12),

          _settingsTile(
            title: "Holiday Mode",
            subtitle: "Temporarily pause your store visibility",
            icon: Icons.beach_access_outlined,
            trailing: Switch(
              value: _isHolidayMode,
              activeColor: AppColors.primary,
              onChanged: (v) {
                setState(() => _isHolidayMode = v);
              },
            ),
          ),
          _settingsTile(
            title: "Deactivate Store",
            subtitle: "Permanently close your merchant account",
            icon: Icons.no_accounts_outlined,
            isDestructive: true,
            onTap: () {
              // TODO: Add confirmation dialog
            },
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildSectionLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: AppColors.textSecondary,
        letterSpacing: 0.5,
      ),
    );
  }

  Widget _buildShopProfileHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.textSecondary.withOpacity(0.05)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.bottomRight,
            children: [
              CircleAvatar(
                radius: 45,
                backgroundColor: AppColors.primary.withOpacity(0.1),
                child: const Icon(Icons.storefront_rounded, size: 40, color: AppColors.primary),
              ),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Colors.blue,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check, size: 14, color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            "Elite Tech Store",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, letterSpacing: -0.5),
          ),
          const SizedBox(height: 4),
          const Text(
            "Ilorin, Nigeria • Joined March 2026",
            style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                side: BorderSide(color: AppColors.primary.withOpacity(0.5)),
              ),
              child: const Text(
                "View Public Profile",
                style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary),
              ),
            ),
          ),
        ],
      ),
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
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.textSecondary.withOpacity(0.03)),
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: (isDestructive ? Colors.red : AppColors.primary).withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            size: 20,
            color: isDestructive ? Colors.red : AppColors.primary,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 15,
            color: isDestructive ? Colors.red : AppColors.textPrimary,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
        ),
        trailing: trailing ?? const Icon(Icons.chevron_right, size: 18, color: AppColors.textSecondary),
      ),
    );
  }
}