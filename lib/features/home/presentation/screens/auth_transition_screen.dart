import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';

class AuthTransitionScreen extends StatefulWidget {
  const AuthTransitionScreen({super.key});

  @override
  State<AuthTransitionScreen> createState() => _AuthTransitionScreenState();
}

class _AuthTransitionScreenState extends State<AuthTransitionScreen> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    // 7.2: Soft entry animation for the brand mark
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _scaleAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.elasticOut,
    );

    _animationController.forward();
    _determineNavigation();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _determineNavigation() async {
    // 7.2: Brief delay for branding/UX logic sync
    await Future.delayed(const Duration(milliseconds: 2500));

    if (!mounted) return;

    // TODO: Connect to your Preferences or Auth Provider
    // Logic: If first time -> Purpose Selection (8.0). If returning -> Last Mode.
    bool isFirstTime = true;

    if (isFirstTime) {
      context.go('/purpose-selection');
    } else {
      // Defaulting to the Buyer experience for returning users
      context.go('/buyer-home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 7.2: Animated User Identity Placeholder
            ScaleTransition(
              scale: _scaleAnimation,
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.05),
                      blurRadius: 20,
                      spreadRadius: 5,
                    )
                  ],
                  border: Border.all(
                    color: AppColors.primary.withOpacity(0.1),
                    width: 1.5,
                  ),
                ),
                child: const Icon(
                  Icons.face_unlock_rounded, // Premium "Secure Entry" icon
                  size: 56,
                  color: AppColors.primary,
                ),
              ),
            ),
            const SizedBox(height: 40),

            // Personalized Greeting Header
            const Text(
              "Welcome back, Hilosthone",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: AppColors.textPrimary,
                letterSpacing: -0.8,
              ),
            ),
            const SizedBox(height: 12),

            const Text(
              "Syncing your Flurzi ecosystem details...",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 15,
                height: 1.6,
              ),
            ),

            const SizedBox(height: 64),

            // 7.2: High-Performance Progress Indicator
            SizedBox(
              width: 140,
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(12)),
                    child: LinearProgressIndicator(
                      minHeight: 3,
                      backgroundColor: AppColors.surface,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        AppColors.primary.withOpacity(0.8),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    "SECURE BOOT",
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 2,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}