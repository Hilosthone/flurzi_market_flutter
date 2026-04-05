import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';
import 'package:flurzi_market/routes/app_router.dart';
import 'package:flurzi_market/core/common_widgets/flurzi_button.dart';
import 'package:flurzi_market/core/common_widgets/flurzi_text_field.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  void _handleBiometricAuth(BuildContext context) {
    debugPrint("Initializing Secure Biometric Handshake...");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: Padding(
          padding: const EdgeInsets.only(left: 12.0),
          child: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded,
                color: AppColors.textPrimary, size: 20),
            onPressed: () => context.pop(),
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 28.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              // --- 🏛️ HEADER SECTION ---
              const Text(
                "Welcome Back",
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w900,
                  color: AppColors.primary,
                  letterSpacing: -1.8,
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                "Sign in to access your elite marketplace dashboard and global trade tools.",
                style: TextStyle(
                  fontSize: 15,
                  color: AppColors.textSecondary.withOpacity(0.7),
                  height: 1.6,
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 48),

              // --- 🏛️ FORM SECTION ---
              const FlurziTextField(
                label: "Email Address",
                hint: "name@company.com",
                keyboardType: TextInputType.emailAddress,
                prefixIcon: Icons.alternate_email_rounded,
              ),

              const SizedBox(height: 24),

              // ✅ Eye icon is handled internally by our upgraded FlurziTextField
              const FlurziTextField(
                label: "Secure Password",
                hint: "••••••••••••",
                isPassword: true,
                prefixIcon: Icons.shield_moon_outlined,
              ),

              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => context.pushNamed(AppRouteNames.forgotPassword),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    overlayColor: AppColors.primary.withOpacity(0.1),
                  ),
                  child: const Text(
                    "Recovery Password?",
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 13,
                      letterSpacing: -0.2,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // --- 🏛️ ACTION HUB ---
              Row(
                children: [
                  Expanded(
                    flex: 5,
                    child: FlurziButton(
                      text: "Sign In",
                      icon: Icons.lock_open_rounded,
                      onPressed: () => context.goNamed(AppRouteNames.authTransition),
                    ),
                  ),
                  const SizedBox(width: 16),

                  _buildBiometricButton(context),
                ],
              ),

              const SizedBox(height: 54),

              // --- 🏛️ SOCIAL INTEGRATION ---
              Row(
                children: [
                  Expanded(child: Divider(color: AppColors.divider.withOpacity(0.4), thickness: 1)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                      "SECURE ACCESS",
                      style: TextStyle(
                          color: AppColors.textSecondary.withOpacity(0.4),
                          fontSize: 10,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 2.5
                      ),
                    ),
                  ),
                  Expanded(child: Divider(color: AppColors.divider.withOpacity(0.4), thickness: 1)),
                ],
              ),

              const SizedBox(height: 32),

              Row(
                children: [
                  _socialTile(Icons.g_mobiledata_rounded, "Google", () {}),
                  const SizedBox(width: 16),
                  _socialTile(Icons.apple_rounded, "Apple", () {}),
                ],
              ),

              const SizedBox(height: 48),

              // --- 🏛️ FOOTER ---
              Center(
                child: GestureDetector(
                  onTap: () => context.pushNamed(AppRouteNames.createAccount),
                  child: MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: RichText(
                      text: const TextSpan(
                        text: "New to the ecosystem? ",
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                        children: [
                          TextSpan(
                            text: "Join Now",
                            style: TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ],
                      ),
                    ),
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

  Widget _buildBiometricButton(BuildContext context) {
    return Container(
      height: 56,
      width: 56,
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.06),
        borderRadius: BorderRadius.circular(18), // Slightly more rounded
        border: Border.all(color: AppColors.primary.withOpacity(0.12)),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _handleBiometricAuth(context),
          borderRadius: BorderRadius.circular(18),
          splashColor: AppColors.primary.withOpacity(0.1),
          child: const Icon(Icons.fingerprint_rounded, color: AppColors.primary, size: 28),
        ),
      ),
    );
  }

  Widget _socialTile(IconData icon, String label, VoidCallback onTap) {
    return Expanded(
      child: OutlinedButton.icon(
        onPressed: onTap,
        icon: Icon(icon, size: 22),
        label: Text(label),
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(double.infinity, 54),
          foregroundColor: AppColors.textPrimary,
          side: BorderSide(color: AppColors.divider.withOpacity(0.6)),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 14,
            letterSpacing: -0.2,
          ),
        ),
      ),
    );
  }
}