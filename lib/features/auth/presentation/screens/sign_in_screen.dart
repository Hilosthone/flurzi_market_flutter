// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:flurzi_market/core/constants/app_colors.dart';
// import 'package:flurzi_market/core/common_widgets/flurzi_button.dart';
// import 'package:flurzi_market/core/common_widgets/flurzi_text_field.dart';
//
// class SignInScreen extends StatelessWidget {
//   const SignInScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back_ios_new, color: AppColors.textPrimary, size: 20),
//           onPressed: () => context.pop(),
//         ),
//       ),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Welcome Header
//               const Text(
//                 "Welcome Back",
//                 style: TextStyle(
//                   fontSize: 32,
//                   fontWeight: FontWeight.bold,
//                   color: AppColors.textPrimary,
//                   letterSpacing: -0.5,
//                 ),
//               ),
//               const SizedBox(height: 12),
//               const Text(
//                 "Sign in to continue to the marketplace.",
//                 style: TextStyle(
//                   fontSize: 16,
//                   color: AppColors.textSecondary,
//                   height: 1.5,
//                 ),
//               ),
//               const SizedBox(height: 40),
//
//               // Form Fields
//               const FlurziTextField(
//                 label: "Email Address",
//                 hint: "Enter your email",
//                 keyboardType: TextInputType.emailAddress,
//                 prefixIcon: Icons.email_outlined,
//               ),
//               const SizedBox(height: 24),
//               const FlurziTextField(
//                 label: "Password",
//                 hint: "Enter your password",
//                 isPassword: true,
//                 prefixIcon: Icons.lock_outline_rounded,
//               ),
//
//               // Forgot Password Link
//               Align(
//                 alignment: Alignment.centerRight,
//                 child: TextButton(
//                   onPressed: () => context.push('/forgot-password'),
//                   style: TextButton.styleFrom(
//                     foregroundColor: AppColors.primary,
//                     padding: EdgeInsets.zero,
//                   ),
//                   child: const Text(
//                     "Forgot Password?",
//                     style: TextStyle(fontWeight: FontWeight.w600),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 32),
//
//               // 7.1: Authenticated Entry Logic
//               FlurziButton(
//                 text: "Sign In",
//                 onPressed: () {
//                   context.go('/auth-transition');
//                 },
//               ),
//
//               const SizedBox(height: 32),
//
//               // --- SOCIAL AUTH SECTION ---
//               Row(
//                 children: [
//                   Expanded(child: Divider(color: AppColors.textSecondary.withOpacity(0.2))),
//                   const Padding(
//                     padding: EdgeInsets.symmetric(horizontal: 16.0),
//                     child: Text(
//                       "Or continue with",
//                       style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
//                     ),
//                   ),
//                   Expanded(child: Divider(color: AppColors.textSecondary.withOpacity(0.2))),
//                 ],
//               ),
//
//               const SizedBox(height: 32),
//
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   _socialButton(
//                     icon: Icons.g_mobiledata_rounded, // Placeholder for Google
//                     onTap: () {},
//                     color: Colors.red.shade600,
//                   ),
//                   _socialButton(
//                     icon: Icons.facebook_rounded,
//                     onTap: () {},
//                     color: Colors.blue.shade800,
//                   ),
//                   _socialButton(
//                     icon: Icons.apple_rounded,
//                     onTap: () {},
//                     color: Colors.black,
//                   ),
//                 ],
//               ),
//               // ---------------------------
//
//               const SizedBox(height: 40),
//
//               // Create Account Footer
//               Center(
//                 child: GestureDetector(
//                   onTap: () => context.push('/create-account'),
//                   child: MouseRegion(
//                     cursor: SystemMouseCursors.click,
//                     child: RichText(
//                       text: const TextSpan(
//                         text: "Don't have an account? ",
//                         style: TextStyle(color: AppColors.textSecondary, fontSize: 15),
//                         children: [
//                           TextSpan(
//                             text: "Create Account",
//                             style: TextStyle(
//                               color: AppColors.primary,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 32),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   // Social Button Widget Builder
//   Widget _socialButton({
//     required IconData icon,
//     required VoidCallback onTap,
//     required Color color
//   }) {
//     return InkWell(
//       onTap: onTap,
//       borderRadius: BorderRadius.circular(16),
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(16),
//           border: Border.all(color: AppColors.textSecondary.withOpacity(0.1)),
//           color: AppColors.surface,
//         ),
//         child: Icon(icon, color: color, size: 28),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';
import 'package:flurzi_market/core/common_widgets/flurzi_button.dart';
import 'package:flurzi_market/core/common_widgets/flurzi_text_field.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  // 🔐 Logic for Biometric Authentication (Component building next)
  void _handleBiometricAuth(BuildContext context) {
    // This will be connected to our LocalAuth service soon
    debugPrint("Triggering Biometric Authentication...");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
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
              // Welcome Header
              const Text(
                "Welcome Back",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                  color: AppColors.textPrimary,
                  letterSpacing: -1.0,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                "Sign in to continue to the marketplace.",
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.textSecondary,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 40),

              // Form Fields
              const FlurziTextField(
                label: "Email Address",
                hint: "Enter your email",
                keyboardType: TextInputType.emailAddress,
                prefixIcon: Icons.email_outlined,
              ),
              const SizedBox(height: 24),
              const FlurziTextField(
                label: "Password",
                hint: "Enter your password",
                isPassword: true,
                prefixIcon: Icons.lock_outline_rounded,
              ),

              // Forgot Password Link
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => context.push('/forgot-password'),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    padding: EdgeInsets.zero,
                  ),
                  child: const Text(
                    "Forgot Password?",
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // --- PRIMARY ACTION SECTION ---
              Row(
                children: [
                  Expanded(
                    flex: 4,
                    child: FlurziButton(
                      text: "Sign In",
                      onPressed: () => context.go('/auth-transition'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // 🛡️ Biometric Quick-Access Button
                  Container(
                    height: 56, // Matching FlurziButton height
                    width: 56,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.primary.withOpacity(0.2)),
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.fingerprint_rounded, color: AppColors.primary, size: 30),
                      onPressed: () => _handleBiometricAuth(context),
                      tooltip: "Biometric Sign In",
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 40),

              // --- SOCIAL AUTH SECTION ---
              Row(
                children: [
                  Expanded(child: Divider(color: AppColors.textSecondary.withOpacity(0.1))),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.0),
                    child: Text(
                      "Or continue with",
                      style: TextStyle(color: AppColors.textSecondary, fontSize: 13, fontWeight: FontWeight.w500),
                    ),
                  ),
                  Expanded(child: Divider(color: AppColors.textSecondary.withOpacity(0.1))),
                ],
              ),

              const SizedBox(height: 32),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _socialButton(
                    icon: Icons.g_mobiledata_rounded,
                    onTap: () {},
                    color: Colors.red.shade600,
                  ),
                  _socialButton(
                    icon: Icons.facebook_rounded,
                    onTap: () {},
                    color: Colors.blue.shade800,
                  ),
                  _socialButton(
                    icon: Icons.apple_rounded,
                    onTap: () {},
                    color: Colors.black,
                  ),
                ],
              ),

              const SizedBox(height: 48),

              // Create Account Footer
              Center(
                child: GestureDetector(
                  onTap: () => context.push('/create-account'),
                  child: RichText(
                    text: const TextSpan(
                      text: "Don't have an account? ",
                      style: TextStyle(color: AppColors.textSecondary, fontSize: 15),
                      children: [
                        TextSpan(
                          text: "Create Account",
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
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  // Social Button Widget Builder
  Widget _socialButton({
    required IconData icon,
    required VoidCallback onTap,
    required Color color
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.textSecondary.withOpacity(0.08)),
          color: AppColors.surface,
        ),
        child: Icon(icon, color: color, size: 28),
      ),
    );
  }
}