import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';

class BuyerExploreTab extends StatelessWidget {
  const BuyerExploreTab({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> categories = [
      {'name': 'Gadgets', 'icon': Icons.devices_other_rounded, 'count': '1.2k+', 'color': Colors.blueAccent, 'desc': 'Latest smartphones, wearables, and tech accessories.'},
      {'name': 'Tech Courses', 'icon': Icons.terminal_rounded, 'count': '850+', 'color': Colors.orangeAccent, 'desc': 'Master MERN, Flutter, and Cloud Engineering.'},
      {'name': 'Fashion', 'icon': Icons.checkroom_rounded, 'count': '2.4k+', 'color': Colors.pinkAccent, 'desc': 'Premium apparel and designer collections.'},
      {'name': 'Expert Services', 'icon': Icons.psychology_rounded, 'count': '400+', 'color': Colors.teal, 'desc': 'Professional consulting and technical freelancing.'},
      {'name': 'Home Office', 'icon': Icons.weekend_rounded, 'count': '1.1k+', 'color': Colors.indigoAccent, 'desc': 'Ergonomic setups and productivity hardware.'},
      {'name': 'Software & SaaS', 'icon': Icons.code_rounded, 'count': '320+', 'color': Colors.deepPurpleAccent, 'desc': 'Enterprise licenses and productivity tools.'},
      {'name': 'Cloud Credits', 'icon': Icons.cloud_done_rounded, 'count': '150+', 'color': Colors.lightBlue, 'desc': 'Compute power and storage solutions.'},
      {'name': 'UI/UX Kits', 'icon': Icons.auto_awesome_mosaic_rounded, 'count': '520+', 'color': Colors.purpleAccent, 'desc': 'Design systems and high-fidelity templates.'},
      {'name': 'Marketing', 'icon': Icons.campaign_rounded, 'count': '210+', 'color': Colors.redAccent, 'desc': 'Ad credits and digital growth strategies.'},
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: GridView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            physics: const BouncingScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.88,
            ),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final category = categories[index];
              return _buildCategoryCard(context, category);
            },
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryCard(BuildContext context, Map<String, dynamic> category) {
    final Color accentColor = category['color'] as Color;

    return InkWell(
      onTap: () {
        HapticFeedback.mediumImpact();
        _showCategoryPreview(context, category);
      },
      borderRadius: BorderRadius.circular(24),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: AppColors.textSecondary.withOpacity(0.05),
            width: 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: accentColor.withOpacity(0.07),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(category['icon'] as IconData, color: accentColor, size: 24),
            ),
            const SizedBox(height: 12),
            Text(
              category['name'] as String,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 6),
            Text(
              category['count'] as String,
              style: TextStyle(fontSize: 9, color: AppColors.textSecondary.withOpacity(0.7), fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }

  // 🏛️ The "Pop" - Professional Bottom Sheet Preview
  void _showCategoryPreview(BuildContext context, Map<String, dynamic> category) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10))),
            const SizedBox(height: 24),
            CircleAvatar(
              radius: 30,
              backgroundColor: (category['color'] as Color).withOpacity(0.1),
              child: Icon(category['icon'] as IconData, color: category['color'] as Color, size: 32),
            ),
            const SizedBox(height: 16),
            Text(
              category['name'].toString().toUpperCase(),
              style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18, letterSpacing: 1),
            ),
            const SizedBox(height: 8),
            Text(
              category['desc'] as String,
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary, fontSize: 14, height: 1.5),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
                child: const Text("EXPLORE CATEGORY", style: TextStyle(fontWeight: FontWeight.w900, color: Colors.white)),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}