import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';
import 'package:flurzi_market/core/common_widgets/flurzi_button.dart';
import 'package:flurzi_market/core/common_widgets/flurzi_text_field.dart';
import 'package:flurzi_market/routes/app_router.dart';

class ForgotPasswordRequestScreen extends StatelessWidget {
  const ForgotPasswordRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: AppColors.textPrimary, size: 18),
          onPressed: () => context.pop(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center, // 🏛️ Centered for Premium Feel
            children: [
              const SizedBox(height: 20),

              // --- 🛡️ SECURITY ICON ---
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.05),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.lock_reset_rounded,
                  color: AppColors.primary,
                  size: 40,
                ),
              ),

              const SizedBox(height: 32),

              // --- 🏛️ HEADER ---
              const Text(
                "Forgot Password",
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: AppColors.textPrimary,
                    letterSpacing: -0.8
                ),
              ),
              const SizedBox(height: 12),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.0),
                child: Text(
                  "Don't worry! Enter your registered email below to receive a secure password reset code.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                      height: 1.6
                  ),
                ),
              ),

              const SizedBox(height: 48),

              // --- 🏛️ INPUT FIELD ---
              const FlurziTextField(
                label: "Email Address",
                hint: "e.g. suly.dev@london.com", // Foreign context hint
                keyboardType: TextInputType.emailAddress,
                prefixIcon: Icons.alternate_email_rounded,
              ),

              const SizedBox(height: 48),

              // --- 🏛️ ACTION BUTTON ---
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.75, // Moderate width
                child: FlurziButton(
                  text: "Send Reset Code",
                  onPressed: () => context.pushNamed(AppRouteNames.passwordResetCode),
                ),
              ),

              const SizedBox(height: 32),

              // --- 🏛️ HELP TEXT ---
              GestureDetector(
                onTap: () => context.pop(),
                child: RichText(
                  text: const TextSpan(
                    text: "Remember your password? ",
                    style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
                    children: [
                      TextSpan(
                        text: "Try Signing In",
                        style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w800
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}