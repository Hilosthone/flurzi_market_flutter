import 'package:flutter/material.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';
import 'package:flurzi_market/core/common_widgets/flurzi_button.dart';

class BuyerCartTab extends StatelessWidget {
  const BuyerCartTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.background,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 7.10: Enhanced Shopping Cart Empty State
            Container(
              height: 120,
              width: 120,
              decoration: BoxDecoration(
                color: AppColors.surface,
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.textSecondary.withOpacity(0.05),
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.02),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: const Icon(
                  Icons.shopping_basket_rounded,
                  size: 56,
                  color: AppColors.textSecondary
              ),
            ),
            const SizedBox(height: 32),

            // Text Content
            const Text(
              "Your Cart is Empty",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              "Looks like you haven't added any products or courses to your cart yet. Let's find something amazing for you.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                color: AppColors.textSecondary,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 40),

            // Primary Action
            SizedBox(
              width: 200,
              child: FlurziButton(
                text: "Start Shopping",
                onPressed: () {
                  // TODO: Use a callback or Provider to switch the
                  // BuyerHomeScreen index back to 0 (Marketplace)
                },
              ),
            ),
            const SizedBox(height: 16),

            // Secondary Subtle Action
            TextButton(
              onPressed: () {
                // Navigate to saved/wishlist items
              },
              child: const Text(
                "View Saved Items",
                style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}