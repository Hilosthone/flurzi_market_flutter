import 'package:flutter/material.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';
import 'package:flurzi_market/core/common_widgets/flurzi_button.dart';

class AccountSuspendedScreen extends StatelessWidget {
  const AccountSuspendedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.warning_amber_rounded, size: 80, color: AppColors.warning),
            const SizedBox(height: 24),
            const Text(
              "Account Suspended",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              "Your account has been temporarily suspended due to a policy violation. Please contact support for more information.",
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 40),
            FlurziButton(
              text: "Contact Support",
              onPressed: () {
                // Navigate to Support (Section 7.15)
              },
            ),
          ],
        ),
      ),
    );
  }
}