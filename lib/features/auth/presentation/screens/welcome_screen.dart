import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';
import 'package:flurzi_market/core/common_widgets/flurzi_button.dart';
import 'package:flurzi_market/routes/app_router.dart';
import 'package:flurzi_market/core/common_widgets/flurzi_logo.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          // 🏛️ Subtle top-glow gradient reflecting the Electric Blue theme
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: const [0.0, 0.4],
            colors: [
              AppColors.primary.withOpacity(0.08),
              AppColors.background,
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28.0),
            child: Column(
              children: [
                const Spacer(flex: 3),

                // --- 🏛️ BRANDING SECTION ---
                // Using the stylized .png logo with the custom glow widget
                const FlurziLogo(height: 140, hasGlow: true),

                const SizedBox(height: 32),
                const Text(
                  "Flurzi Market",
                  style: TextStyle(
                    fontSize: 38,
                    fontWeight: FontWeight.w900,
                    color: AppColors.textPrimary,
                    letterSpacing: -1.8,
                  ),
                ),
                const SizedBox(height: 16),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12.0),
                  child: Text(
                    "The elite marketplace for purpose-driven buyers, sellers, and lifelong learners.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.textSecondary,
                      height: 1.6,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),

                const Spacer(flex: 4),

                // --- 🏛️ ACTION SECTION ---
                // Using compatible premium icons and strict navigation names
                FlurziButton(
                  text: "Create Account",
                  icon: Icons.person_add_rounded, // 🏛️ Fixed for 3.41.5 compatibility
                  onPressed: () => context.pushNamed(AppRouteNames.createAccount),
                ),
                const SizedBox(height: 16),
                FlurziButton(
                  text: "Sign In",
                  isSecondary: true,
                  icon: Icons.login_rounded, // 🏛️ Added for symmetry
                  onPressed: () => context.pushNamed(AppRouteNames.signIn),
                ),

                const SizedBox(height: 40),

                // --- 🏛️ LEGAL FOOTER ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _linkText(context, "Terms", AppRouteNames.terms),
                    _dot(),
                    _linkText(context, "Privacy", AppRouteNames.privacy),
                    _dot(),
                    _linkText(context, "Guidelines", AppRouteNames.guidelines),
                  ],
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _linkText(BuildContext context, String title, String routeName) {
    return InkWell(
      onTap: () => context.pushNamed(routeName),
      borderRadius: BorderRadius.circular(4),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        child: Text(
          title,
          style: const TextStyle(
            color: AppColors.primary,
            fontSize: 13,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.2,
          ),
        ),
      ),
    );
  }

  Widget _dot() => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 2.0),
    child: Text(
      "•",
      style: TextStyle(
        color: AppColors.textSecondary.withOpacity(0.3),
        fontSize: 14,
      ),
    ),
  );
}