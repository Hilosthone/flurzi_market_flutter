import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';
import 'package:flurzi_market/core/common_widgets/flurzi_button.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              const Spacer(flex: 2),
              // Logo Placeholder
              const FlutterLogo(size: 80),
              const SizedBox(height: 24),
              const Text(
                "Welcome to Flurzi",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                "The purpose-driven marketplace for buyers and sellers.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.textSecondary,
                ),
              ),
              const Spacer(flex: 3),

              // Action Buttons
              FlurziButton(
                text: "Create Account",
                onPressed: () => context.push('/create-account'),
              ),
              const SizedBox(height: 16),
              FlurziButton(
                text: "Sign In",
                isSecondary: true,
                onPressed: () => context.push('/sign-in'),
              ),
              const SizedBox(height: 32),

              // Legal Links (Sec 6.11 - 6.13)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _linkText(context, "Terms", "/terms"),
                  _dot(),
                  _linkText(context, "Privacy", "/privacy"),
                  _dot(),
                  _linkText(context, "Guidelines", "/guidelines"),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _linkText(BuildContext context, String title, String route) {
    return GestureDetector(
      onTap: () => context.push(route),
      child: Text(
        title,
        style: const TextStyle(color: AppColors.primary, fontSize: 12),
      ),
    );
  }

  Widget _dot() => const Padding(
    padding: EdgeInsets.symmetric(horizontal: 8.0),
    child: Text("•", style: TextStyle(color: AppColors.textSecondary)),
  );
}