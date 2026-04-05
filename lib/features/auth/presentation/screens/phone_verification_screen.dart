import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';
import 'package:flurzi_market/core/common_widgets/flurzi_button.dart';
import 'package:flurzi_market/core/common_widgets/loading_overlay.dart';
import 'package:flurzi_market/core/common_widgets/flurzi_loader.dart';
import 'package:flurzi_market/routes/app_router.dart';

class PhoneVerificationScreen extends StatefulWidget {
  const PhoneVerificationScreen({super.key});

  @override
  State<PhoneVerificationScreen> createState() => _PhoneVerificationScreenState();
}

class _PhoneVerificationScreenState extends State<PhoneVerificationScreen> {
  int _timerSeconds = 60;
  Timer? _timer;
  bool _isLoading = false;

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

  // --- 🏛️ SECURE VERIFICATION PROTOCOL ---
  Future<void> _handleVerify() async {
    String otp = _controllers.map((e) => e.text).join();
    if (otp.length < 6) return;

    setState(() => _isLoading = true);
    HapticFeedback.mediumImpact();

    // Simulate "Ecosystem Handshake" logic
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() => _isLoading = false);
      HapticFeedback.heavyImpact();
      _showSuccessDialog(context);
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
    return Stack(
      children: [
        Scaffold(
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
              padding: const EdgeInsets.symmetric(horizontal: 28.0),
              child: Column(
                children: [
                  const SizedBox(height: 20),

                  // --- 🏛️ HEADER ---
                  const Text(
                    "Verify Phone",
                    style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w900,
                        color: AppColors.textPrimary,
                        letterSpacing: -1.2
                    ),
                  ),
                  const SizedBox(height: 12),
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      text: "Enter the 6-digit code sent to \n",
                      style: TextStyle(fontSize: 15, color: AppColors.textSecondary.withOpacity(0.7), height: 1.5),
                      children: const [
                        TextSpan(
                          text: "+234 ••• ••• 7240",
                          style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w900, fontSize: 16),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 54),

                  // --- 🏛️ OTP INPUT ENGINE ---
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(6, (index) => _buildOtpNode(index)),
                  ),

                  const SizedBox(height: 54),

                  // --- 🏛️ ACTION HUB ---
                  _buildResendSection(),

                  const SizedBox(height: 40),

                  SizedBox(
                    width: double.infinity,
                    child: FlurziButton(
                      text: "VERIFY PROTOCOL",
                      onPressed: _isLoading ? null : _handleVerify,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        // 🏛️ GLASS OVERLAY (Consistent across Ecosystem)
        if (_isLoading) const FlurziOverlay(message: "VERIFYING SECURITY_CODE"),
      ],
    );
  }

  Widget _buildOtpNode(int index) {
    return RawKeyboardListener(
      focusNode: FocusNode(),
      onKey: (event) {
        if (event is RawKeyDownEvent &&
            event.logicalKey == LogicalKeyboardKey.backspace &&
            _controllers[index].text.isEmpty && index > 0) {
          _focusNodes[index - 1].requestFocus();
        }
      },
      child: Container(
        width: 48,
        height: 64,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(color: AppColors.primary.withOpacity(0.04), blurRadius: 20, offset: const Offset(0, 8)),
          ],
        ),
        child: TextField(
          controller: _controllers[index],
          focusNode: _focusNodes[index],
          autofocus: index == 0,
          textAlign: TextAlign.center,
          keyboardType: TextInputType.number,
          maxLength: 1,
          showCursor: false,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: AppColors.primary),
          decoration: InputDecoration(
            counterText: "",
            border: InputBorder.none,
            hintText: "—",
            hintStyle: TextStyle(color: AppColors.textSecondary.withOpacity(0.2)),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: AppColors.textSecondary.withOpacity(0.08)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: AppColors.primary, width: 2),
            ),
          ),
          onChanged: (value) {
            if (value.isNotEmpty) {
              HapticFeedback.selectionClick();
              if (index < 5) {
                _focusNodes[index + 1].requestFocus();
              } else {
                _focusNodes[index].unfocus();
                _handleVerify();
              }
            }
          },
        ),
      ),
    );
  }

  Widget _buildResendSection() {
    return Column(
      children: [
        Text(
          _timerSeconds > 0 ? "RESEND CODE IN 00:${_timerSeconds.toString().padLeft(2, '0')}" : "CODE EXPIRED",
          style: TextStyle(
            color: AppColors.textSecondary.withOpacity(0.4),
            fontSize: 11,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.5,
          ),
        ),
        if (_timerSeconds == 0)
          TextButton(
            onPressed: () {
              HapticFeedback.lightImpact();
              _startTimer();
            },
            child: const Text("RESEND NOW",
                style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w900, fontSize: 13, letterSpacing: 1.0)
            ),
          ),
      ],
    );
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: AlertDialog(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
          content: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const FlurziLoader(size: 60),
                const SizedBox(height: 32),
                const Text(
                    "ACCESS GRANTED",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, letterSpacing: 2, color: AppColors.textPrimary)
                ),
                const SizedBox(height: 12),
                Text(
                  "Verification successful. Your digital identity is now fully provisioned.",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.textSecondary.withOpacity(0.7), fontSize: 14, height: 1.6),
                ),
                const SizedBox(height: 32),
                FlurziButton(
                  text: "ENTER ECOSYSTEM",
                  // 🏛️ Member Fix: Corrected hyphenated name to camelCase
                  onPressed: () => context.goNamed(AppRouteNames.authTransition),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}