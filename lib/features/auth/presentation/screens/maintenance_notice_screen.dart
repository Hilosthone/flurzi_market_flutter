import 'package:flutter/material.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';
import 'package:flurzi_market/core/common_widgets/flurzi_button.dart';

class MaintenanceNoticeScreen extends StatelessWidget {
  const MaintenanceNoticeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.build_circle_outlined, size: 80, color: AppColors.primary),
            const SizedBox(height: 24),
            const Text(
              "Under Maintenance",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              "Flurzi Market is currently upgrading to serve you better. We'll be back online shortly.",
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 40),
            FlurziButton(
              text: "Check Again",
              onPressed: () {
                // Logic to re-trigger the splash check
              },
            ),
          ],
        ),
      ),
    );
  }
}