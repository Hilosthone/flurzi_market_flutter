import 'package:flutter/material.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("Notifications", style: TextStyle(fontWeight: FontWeight.w800)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text("Clear All", style: TextStyle(color: AppColors.primary)),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        children: [
          _sectionLabel("Today"),
          _notificationTile(
            icon: Icons.shopping_cart_outlined,
            title: "New Order Received",
            subtitle: "A customer purchased 'MERN Stack Mastery'.",
            time: "2m ago",
            isUnread: true,
            iconColor: Colors.greenAccent,
          ),
          _notificationTile(
            icon: Icons.account_balance_wallet_outlined,
            title: "Payout Successful",
            subtitle: "Your earnings have been transferred to your bank.",
            time: "1h ago",
            isUnread: true,
            iconColor: AppColors.primary,
          ),
          const SizedBox(height: 20),
          _sectionLabel("Yesterday"),
          _notificationTile(
            icon: Icons.security_outlined,
            title: "Security Alert",
            subtitle: "New login detected from a Chrome browser on Windows.",
            time: "Yesterday",
            isUnread: false,
            iconColor: Colors.orangeAccent,
          ),
          _notificationTile(
            icon: Icons.school_outlined,
            title: "Course Update",
            subtitle: "3 new lessons added to Flutter Architecture.",
            time: "Yesterday",
            isUnread: false,
            iconColor: Colors.purpleAccent,
          ),
        ],
      ),
    );
  }

  Widget _sectionLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, top: 8),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.bold,
          color: AppColors.textSecondary,
        ),
      ),
    );
  }

  Widget _notificationTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required String time,
    required bool isUnread,
    required Color iconColor,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isUnread ? AppColors.surface : Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isUnread ? AppColors.primary.withOpacity(0.1) : Colors.transparent,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontWeight: isUnread ? FontWeight.bold : FontWeight.w600,
                        fontSize: 15,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Text(
                      time,
                      style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(fontSize: 13, color: AppColors.textSecondary, height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}