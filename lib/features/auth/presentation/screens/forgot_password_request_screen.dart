import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';
import 'package:flurzi_market/core/common_widgets/flurzi_button.dart';
import 'package:flurzi_market/core/common_widgets/flurzi_text_field.dart';

class ForgotPasswordRequestScreen extends StatelessWidget {
  const ForgotPasswordRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Forgot Password", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text(
              "Enter your email address and we will send you a 6-digit reset code.",
              style: TextStyle(fontSize: 16, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 32),
            const FlurziTextField(
              label: "Email Address",
              hint: "name@example.com",
              keyboardType: TextInputType.emailAddress,
            ),
            const Spacer(),
            FlurziButton(
              text: "Send Reset Code",
              onPressed: () => context.push('/password-reset-code'),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}