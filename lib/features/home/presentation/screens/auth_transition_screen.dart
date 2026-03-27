import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';

class AuthTransitionScreen extends StatefulWidget {
  const AuthTransitionScreen({super.key});

  @override
  State<AuthTransitionScreen> createState() => _AuthTransitionScreenState();
}

class _AuthTransitionScreenState extends State<AuthTransitionScreen> {
  @override
  void initState() {
    super.initState();
    _determineNavigation();
  }

  void _determineNavigation() async {
    // 1. Brief delay for the "Confident Tech" greeting aesthetic
    await Future.delayed(const Duration(milliseconds: 2000));

    if (!mounted) return;

    // 2. Navigation Logic:
    // For now, we hardcode 'isNewUser' to true to test the Purpose Selection flow.
    // Later, this will check your Backend/Preferences for a 'last_mode' key.
    bool isNewUser = true;

    if (isNewUser) {
      // PATH CHECK: Must match path in AppRouter exactly
      context.go('/purpose-selection');
    } else {
      // Defaulting to Buyer Mode if they aren't new
      context.go('/buyer-home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // User Avatar / Brand Mark
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.surface,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.primary.withOpacity(0.1), width: 2),
              ),
              child: const Icon(
                  Icons.face_retouching_natural_rounded,
                  size: 48,
                  color: AppColors.primary
              ),
            ),
            const SizedBox(height: 32),

            // Personalized Greeting
            const Text(
              "Welcome back, Hilosthone",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 12),

            const Text(
              "Syncing your Flurzi experience...",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 15,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 48),

            // Clean Tech Loader
            const SizedBox(
              width: 120,
              child: ClipRRect(
                borderRadius: BorderRadius.all(Radius.circular(10)),
                child: LinearProgressIndicator(
                  minHeight: 4,
                  backgroundColor: AppColors.surface,
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}