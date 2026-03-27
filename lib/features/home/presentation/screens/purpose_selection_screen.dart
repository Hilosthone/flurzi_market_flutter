import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';

class PurposeSelectionScreen extends StatelessWidget {
  const PurposeSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              const Text(
                "Choose Your Path",
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              const Text(
                "How do you want to use Flurzi Market today? You can switch this later in your profile.",
                style: TextStyle(fontSize: 16, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 40),

              // Purpose Cards
              _buildPurposeCard(
                context,
                title: "I want to Buy",
                subtitle: "Explore products, services, and deals.",
                icon: Icons.shopping_bag_outlined,
                color: AppColors.primary,
                onTap: () => context.go('/buyer-home'),
              ),
              const SizedBox(height: 20),
              _buildPurposeCard(
                context,
                title: "I want to Sell",
                subtitle: "List products and manage your business.",
                icon: Icons.storefront_outlined,
                color: AppColors.success,
                onTap: () => context.go('/seller-home'),
              ),
              const SizedBox(height: 20),
              _buildPurposeCard(
                context,
                title: "I want to Learn",
                subtitle: "Access courses and educational content.",
                icon: Icons.school_outlined,
                color: AppColors.secondary,
                onTap: () => context.go('/learning-home'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPurposeCard(
      BuildContext context, {
        required String title,
        required String subtitle,
        required IconData icon,
        required Color color,
        required VoidCallback onTap,
      }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.textSecondary.withOpacity(0.1)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(fontSize: 14, color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.textSecondary),
          ],
        ),
      ),
    );
  }
}