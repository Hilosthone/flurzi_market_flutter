import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';
import 'package:flurzi_market/core/common_widgets/flurzi_button.dart';
import 'package:flurzi_market/core/common_widgets/flurzi_text_field.dart';
import 'package:flurzi_market/routes/app_router.dart';

class CreateNewPasswordScreen extends StatefulWidget {
  const CreateNewPasswordScreen({super.key});

  @override
  State<CreateNewPasswordScreen> createState() => _CreateNewPasswordScreenState();
}

class _CreateNewPasswordScreenState extends State<CreateNewPasswordScreen> {
  final _passwordController = TextEditingController();
  double _strength = 0;
  bool _isLoading = false;

  void _checkStrength(String value) {
    setState(() {
      // Basic logic: 0.3 for length, 0.3 for numbers, 0.4 for special chars
      _strength = (value.length / 12).clamp(0.0, 0.3);
      if (value.contains(RegExp(r'[0-9]'))) _strength += 0.3;
      if (value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) _strength += 0.4;
    });
  }

  Future<void> _handleReset() async {
    setState(() => _isLoading = true);

    // Simulate API update
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() => _isLoading = false);
      _showSuccessDialog();
    }
  }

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
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 10),
              const Text(
                "Secure Your Account",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: AppColors.textPrimary, letterSpacing: -0.5),
              ),
              const SizedBox(height: 12),
              const Text(
                "Your new password must be different from previously used passwords.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: AppColors.textSecondary, height: 1.5),
              ),
              const SizedBox(height: 40),

              // --- 🏛️ PASSWORD INPUTS ---
              FlurziTextField(
                label: "New Password",
                hint: "Create a strong password",
                isPassword: true,
                controller: _passwordController,
                prefixIcon: Icons.lock_outline_rounded,
                onChanged: _checkStrength, // Ensure your common widget supports this!
              ),
              const SizedBox(height: 12),

              // --- 🏛️ STRENGTH METER ---
              Row(
                children: [
                  Expanded(
                    child: LinearProgressIndicator(
                      value: _strength,
                      backgroundColor: AppColors.divider.withOpacity(0.1),
                      color: _strength < 0.4 ? Colors.red : _strength < 0.7 ? Colors.orange : Colors.green,
                      minHeight: 4,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    _strength < 0.4 ? "Weak" : _strength < 0.7 ? "Moderate" : "Strong",
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.textSecondary),
                  )
                ],
              ),

              const SizedBox(height: 24),
              const FlurziTextField(
                label: "Confirm Password",
                hint: "Repeat for security",
                isPassword: true,
                prefixIcon: Icons.verified_user_outlined,
              ),

              const SizedBox(height: 56),

              // --- 🏛️ CENTERED ACTION ---
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.75,
                child: _isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : FlurziButton(
                  text: "Update Password",
                  onPressed: _handleReset,
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle_rounded, color: Colors.green, size: 60),
            const SizedBox(height: 24),
            const Text("All Set!", style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
            const SizedBox(height: 12),
            const Text(
              "Your password has been successfully updated. You can now log in to your account.",
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13, height: 1.5),
            ),
            const SizedBox(height: 32),
            FlurziButton(
              text: "Sign In Now",
              onPressed: () => context.goNamed(AppRouteNames.signIn),
            ),
          ],
        ),
      ),
    );
  }
}