import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';
import 'package:flurzi_market/core/common_widgets/flurzi_button.dart';
import 'package:flurzi_market/core/common_widgets/flurzi_text_field.dart';
// Note: Ensure your path is lib/routes/app_router.dart or lib/core/app_router.dart
import 'package:flurzi_market/routes/app_router.dart';

class CreateAccountScreen extends StatelessWidget {
  const CreateAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: AppColors.textPrimary, size: 20),
          onPressed: () => context.pop(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Section
              const Text(
                "Create Account",
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w900,
                  color: AppColors.textPrimary,
                  letterSpacing: -1.2,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                "Join the marketplace for buyers, sellers, and elite learners.",
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.textSecondary,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 40),

              // Expanded Registration Form
              Row(
                children: [
                  Expanded(
                    child: const FlurziTextField(
                      label: "First Name",
                      hint: "e.g. John",
                      prefixIcon: Icons.person_outline_rounded,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: const FlurziTextField(
                      label: "Last Name",
                      hint: "e.g. Doe",
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const FlurziTextField(
                label: "Email Address",
                hint: "name@example.com",
                keyboardType: TextInputType.emailAddress,
                prefixIcon: Icons.email_outlined,
              ),
              const SizedBox(height: 20),
              const FlurziTextField(
                label: "Password",
                hint: "Create a strong password",
                isPassword: true,
                prefixIcon: Icons.lock_outline_rounded,
              ),
              const SizedBox(height: 20),
              const FlurziTextField(
                label: "Confirm Password",
                hint: "Repeat your password",
                isPassword: true,
                prefixIcon: Icons.shield_outlined,
              ),

              const SizedBox(height: 40),

              FlurziButton(
                text: "Continue",
                onPressed: () {
                  context.pushNamed(AppRouteNames.phoneVerification);
                },
              ),

              const SizedBox(height: 32),

              // --- SOCIAL REGISTRATION SECTION ---
              Row(
                children: [
                  Expanded(child: Divider(color: AppColors.textSecondary.withOpacity(0.1))),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.0),
                    child: Text(
                      "Or register with",
                      style: TextStyle(color: AppColors.textSecondary, fontSize: 13, fontWeight: FontWeight.w600),
                    ),
                  ),
                  Expanded(child: Divider(color: AppColors.textSecondary.withOpacity(0.1))),
                ],
              ),

              const SizedBox(height: 24),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _socialButton(
                    icon: Icons.g_mobiledata_rounded,
                    color: Colors.red.shade600,
                    onTap: () => print("Google Auth"), // Replace with logic
                  ),
                  _socialButton(
                    icon: Icons.facebook_rounded,
                    color: Colors.blue.shade800,
                    onTap: () => print("Facebook Auth"),
                  ),
                  _socialButton(
                    icon: Icons.apple_rounded,
                    color: Colors.black,
                    onTap: () => print("Apple Auth"),
                  ),
                ],
              ),

              const SizedBox(height: 48),

              // Footer: Legal & Login Link
              Center(
                child: Column(
                  children: [
                    const Text(
                      "By continuing, you agree to our",
                      style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _smallLink(context, "Terms", AppRouteNames.terms),
                        const Text(" & ", style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                        _smallLink(context, "Privacy", AppRouteNames.privacy),
                      ],
                    ),
                    const SizedBox(height: 40),

                    GestureDetector(
                      onTap: () => context.pushNamed(AppRouteNames.signIn),
                      child: RichText(
                        text: const TextSpan(
                          text: "Already have an account? ",
                          style: TextStyle(color: AppColors.textSecondary, fontSize: 15),
                          children: [
                            TextSpan(
                              text: "Sign In",
                              style: TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  // Social Button Widget Architecture
  Widget _socialButton({required IconData icon, required Color color, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.textSecondary.withOpacity(0.1)),
          color: AppColors.surface,
        ),
        child: Icon(icon, color: color, size: 32),
      ),
    );
  }

  Widget _smallLink(BuildContext context, String text, String routeName) {
    return GestureDetector(
      onTap: () => context.pushNamed(routeName),
      child: Text(
        text,
        style: const TextStyle(
          color: AppColors.primary,
          fontSize: 12,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}