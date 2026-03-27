import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';
import 'package:flurzi_market/core/common_widgets/flurzi_button.dart';
import 'package:flurzi_market/core/common_widgets/flurzi_text_field.dart';

class CreateNewPasswordScreen extends StatelessWidget {
  const CreateNewPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("New Password", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text(
              "Set a new password for your Flurzi account.",
              style: TextStyle(fontSize: 16, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 32),
            const FlurziTextField(
              label: "New Password",
              hint: "Minimum 8 characters",
              isPassword: true,
            ),
            const SizedBox(height: 20),
            const FlurziTextField(
              label: "Confirm Password",
              hint: "Re-type password",
              isPassword: true,
            ),
            const Spacer(),
            FlurziButton(
              text: "Reset Password",
              onPressed: () {
                // Logic: Show success then pop to Sign In (6.5)
                context.go('/sign-in');
              },
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}