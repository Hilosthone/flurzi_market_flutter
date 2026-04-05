import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';
import 'package:flurzi_market/core/common_widgets/flurzi_button.dart';
import 'package:flurzi_market/routes/app_router.dart';

class PasswordResetCodeScreen extends StatefulWidget {
  const PasswordResetCodeScreen({super.key});

  @override
  State<PasswordResetCodeScreen> createState() => _PasswordResetCodeScreenState();
}

class _PasswordResetCodeScreenState extends State<PasswordResetCodeScreen> {
  int _timerSeconds = 60;
  Timer? _timer;
  bool _isLoading = false;

  // Controllers and FocusNodes for refined input control
  final List<TextEditingController> _controllers = List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    setState(() => _timerSeconds = 60);
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_timerSeconds == 0) {
        timer.cancel();
        setState(() {});
      } else {
        setState(() => _timerSeconds--);
      }
    });
  }

  Future<void> _handleVerify() async {
    // Collect the code
    String code = _controllers.map((e) => e.text).join();
    if (code.length < 6) return;

    setState(() => _isLoading = true);

    // 🏛️ Simulate API verification for premium feel
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() => _isLoading = false);
      // Navigate to create new password
      context.pushNamed(AppRouteNames.createNewPassword);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (var node in _focusNodes) node.dispose();
    for (var controller in _controllers) controller.dispose();
    super.dispose();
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
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center, // 🏛️ Centered Layout
            children: [
              const SizedBox(height: 20),
              const Text(
                "Verify Email",
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: AppColors.textPrimary,
                    letterSpacing: -0.8
                ),
              ),
              const SizedBox(height: 12),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  text: "We've sent a code to your email \n",
                  style: const TextStyle(fontSize: 14, color: AppColors.textSecondary, height: 1.5),
                  children: [
                    TextSpan(
                      text: "suly.dev@gmail.com", // International context consistency
                      style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w800),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 48),

              // --- 🏛️ PREMIUM OTP INPUT ROW ---
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(6, (index) => _buildOtpBox(index)),
              ),

              const SizedBox(height: 48),

              // --- 🏛️ CENTERED BUTTON WITH LOADING ---
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.75,
                child: _isLoading
                    ? const Center(child: CircularProgressIndicator(strokeWidth: 3))
                    : FlurziButton(
                  text: "Verify Code",
                  onPressed: _handleVerify,
                ),
              ),

              const SizedBox(height: 32),

              // --- 🏛️ RESEND LOGIC ---
              Column(
                children: [
                  Text(
                    _timerSeconds > 0
                        ? "Resend code in 00:${_timerSeconds.toString().padLeft(2, '0')}"
                        : "Didn't receive the email?",
                    style: TextStyle(
                        color: AppColors.textSecondary.withOpacity(0.6),
                        fontSize: 13,
                        fontWeight: FontWeight.w600
                    ),
                  ),
                  if (_timerSeconds == 0)
                    TextButton(
                      onPressed: _startTimer,
                      child: const Text(
                          "Resend Now",
                          style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w800, fontSize: 14)
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOtpBox(int index) {
    return Container(
      width: 46,
      height: 60,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: TextField(
        controller: _controllers[index],
        focusNode: _focusNodes[index],
        autofocus: index == 0,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AppColors.textPrimary),
        decoration: InputDecoration(
          counterText: "",
          border: InputBorder.none,
          hintText: "—",
          hintStyle: TextStyle(color: AppColors.divider.withOpacity(0.4)),
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: AppColors.divider.withOpacity(0.2)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: AppColors.primary, width: 2),
          ),
        ),
        onChanged: (value) {
          if (value.isNotEmpty && index < 5) {
            _focusNodes[index + 1].requestFocus();
          } else if (value.isEmpty && index > 0) {
            _focusNodes[index - 1].requestFocus();
          }

          // Auto-verify when the last digit is entered
          if (index == 5 && value.isNotEmpty) {
            _handleVerify();
          }
        },
      ),
    );
  }
}