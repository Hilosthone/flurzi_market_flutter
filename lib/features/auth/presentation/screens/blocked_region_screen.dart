import 'package:flutter/material.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';

class BlockedRegionScreen extends StatelessWidget {
  const BlockedRegionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Padding(
        padding: EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.public_off_rounded, size: 80, color: AppColors.textSecondary),
            SizedBox(height: 24),
            Text(
              "Not Available",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Text(
              "Flurzi Market is not currently available in your region. We are working hard to expand our reach!",
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}