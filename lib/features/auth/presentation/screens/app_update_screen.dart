import 'package:flutter/material.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';
import 'package:flurzi_market/core/common_widgets/flurzi_button.dart';

class AppUpdateScreen extends StatelessWidget {
  const AppUpdateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.system_update_rounded, size: 80, color: AppColors.primary),
            const SizedBox(height: 24),
            const Text(
              "Update Required",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              "A new version of Flurzi Market is available with critical security updates and new features.",
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 40),
            FlurziButton(
              text: "Update Now",
              onPressed: () {
                // Logic: Launch Play Store or App Store URL
              },
            ),
          ],
        ),
      ),
    );
  }
}