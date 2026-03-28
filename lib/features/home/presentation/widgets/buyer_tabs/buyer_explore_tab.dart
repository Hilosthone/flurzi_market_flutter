import 'package:flutter/material.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';

class BuyerExploreTab extends StatelessWidget {
  const BuyerExploreTab({super.key});

  @override
  Widget build(BuildContext context) {
    // 7.8: High-Performance Category Data
    final categories = [
      {'name': 'Gadgets', 'icon': Icons.devices_other_rounded, 'count': '1.2k+'},
      {'name': 'Tech Courses', 'icon': Icons.terminal_rounded, 'count': '850+'},
      {'name': 'Fashion', 'icon': Icons.checkroom_rounded, 'count': '2.4k+'},
      {'name': 'Expert Services', 'icon': Icons.psychology_rounded, 'count': '400+'},
      {'name': 'Home Office', 'icon': Icons.weekend_rounded, 'count': '1.1k+'},
      {'name': 'Software', 'icon': Icons.code_rounded, 'count': '320+'},
    ];

    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      physics: const BouncingScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 20,
        crossAxisSpacing: 20,
        childAspectRatio: 1.1,
      ),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final category = categories[index];

        return InkWell(
          onTap: () {
            // Logic to filter marketplace by category
          },
          borderRadius: BorderRadius.circular(24),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: AppColors.textSecondary.withOpacity(0.08),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // 7.8: Icon Branding with Glassmorphism touch
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.08),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    category['icon'] as IconData,
                    color: AppColors.primary,
                    size: 32,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  category['name'] as String,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                    color: AppColors.textPrimary,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  category['count'] as String,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary.withOpacity(0.7),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}