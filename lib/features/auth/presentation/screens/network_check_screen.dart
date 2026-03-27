import 'package:flutter/material.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';
import 'package:flurzi_market/core/common_widgets/flurzi_button.dart';

class NetworkCheckScreen extends StatelessWidget {
  const NetworkCheckScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.wifi_off_rounded, size: 80, color: AppColors.error),
            const SizedBox(height: 24),
            const Text(
              "No Connection",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              "Please check your internet settings and try again to access Flurzi Market.",
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 40),
            FlurziButton(
              text: "Retry Connection",
              onPressed: () {
                // Logic to re-check connectivity
              },
            ),
          ],
        ),
      ),
    );
  }
}