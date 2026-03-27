import 'package:flutter/material.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';
import 'package:flurzi_market/core/common_widgets/flurzi_button.dart';

class ResendLimitScreen extends StatelessWidget {
  const ResendLimitScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.timer_outlined, size: 80, color: AppColors.warning),
            const SizedBox(height: 24),
            const Text(
              "Too Many Requests",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              "For security reasons, please wait 60 seconds before requesting a new verification code.",
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 40),
            FlurziButton(
              text: "Try Again Now",
              onPressed: () {
                // Logic: Check if 60s passed, then pop back
              },
            ),
          ],
        ),
      ),
    );
  }
}