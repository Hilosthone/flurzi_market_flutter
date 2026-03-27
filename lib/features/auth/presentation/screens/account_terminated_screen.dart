import 'package:flutter/material.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';

class AccountTerminatedScreen extends StatelessWidget {
  const AccountTerminatedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Padding(
        padding: EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.gavel_rounded, size: 80, color: AppColors.error),
            SizedBox(height: 24),
            Text(
              "Access Revoked",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Text(
              "This account has been permanently terminated for repeated violations of our Community Guidelines.",
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}