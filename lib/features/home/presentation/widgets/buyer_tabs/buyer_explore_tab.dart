import 'package:flutter/material.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';

class BuyerExploreTab extends StatelessWidget {
  const BuyerExploreTab({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      {'name': 'Gadgets', 'icon': Icons.devices_other},
      {'name': 'Courses', 'icon': Icons.school_outlined},
      {'name': 'Fashion', 'icon': Icons.checkroom},
      {'name': 'Services', 'icon': Icons.build_circle_outlined},
    ];

    return GridView.builder(
      padding: const EdgeInsets.all(20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 1.2,
      ),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.textSecondary.withOpacity(0.1)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(categories[index]['icon'] as IconData, color: AppColors.primary, size: 32),
              const SizedBox(height: 12),
              Text(categories[index]['name'] as String,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        );
      },
    );
  }
}