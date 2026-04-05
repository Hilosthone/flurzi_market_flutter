// import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';
import 'package:flurzi_market/core/common_widgets/flurzi_button.dart';
import 'package:flurzi_market/core/common_widgets/flurzi_text_field.dart';
import 'package:flurzi_market/routes/app_router.dart';
import 'package:flurzi_market/core/common_widgets/loading_overlay.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final PageController _pageController = PageController();
  final _formKey1 = GlobalKey<FormState>();
  final _formKey2 = GlobalKey<FormState>();

  // Controllers
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  int _currentStep = 0;
  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _obscureConfirm = true;

  @override
  void dispose() {
    _pageController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  // 🏛️ Step Navigation Logic
  void _nextStep() {
    if (_formKey1.currentState!.validate()) {
      HapticFeedback.mediumImpact();
      _pageController.nextPage(
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeOutQuart,
      );
      setState(() => _currentStep = 1);
    }
  }

  // 🏛️ Final Registration Handshake
  Future<void> _handleRegistration() async {
    if (_formKey2.currentState!.validate()) {
      setState(() => _isLoading = true);
      HapticFeedback.heavyImpact();

      // 🏛️ 2026 Protocol Delay (Encryption Simulation)
      await Future.delayed(const Duration(seconds: 2));

      if (mounted) {
        setState(() => _isLoading = false);
        context.pushNamed(AppRouteNames.phoneVerification);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          backgroundColor: AppColors.background,
          extendBodyBehindAppBar: true,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, color: AppColors.textPrimary, size: 18),
              onPressed: () {
                if (_currentStep > 0) {
                  _pageController.previousPage(
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.easeIn,
                  );
                  setState(() => _currentStep = 0);
                } else {
                  context.pop();
                }
              },
            ),
          ),
          body: Stack(
            children: [
              _buildBackgroundElements(),
              SafeArea(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 28.0),
                      child: _buildStepProgress(),
                    ),
                    Expanded(
                      child: PageView(
                        controller: _pageController,
                        physics: const NeverScrollableScrollPhysics(), // Force button-only navigation
                        children: [
                          _buildFirstSection(),
                          _buildSecondSection(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (_isLoading) const FlurziOverlay(message: "ENCRYPTING IDENTITY DATA"),
      ],
    );
  }

  // 🏛️ SECTION 1: Personal & Identity
  Widget _buildFirstSection() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 28.0),
      child: Form(
        key: _formKey1,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            _buildHeading("Create Account", "01 Personal Identity"),
            const SizedBox(height: 40),
            const Row(
              children: [
                Expanded(child: FlurziTextField(label: "First Name", hint: "firstName")),
                SizedBox(width: 16),
                Expanded(child: FlurziTextField(label: "Last Name", hint: "lastName")),
              ],
            ),
            const SizedBox(height: 20),
            const FlurziTextField(
              label: "Email Address",
              hint: "professional@example.com",
              prefixIcon: Icons.alternate_email_rounded,
            ),
            const SizedBox(height: 20),
            const FlurziTextField(
              label: "Phone Number",
              hint: "803 000 0000",
              prefixIcon: Icons.phone_android_rounded,
            ),
            const SizedBox(height: 60),
            FlurziButton(text: "CONTINUE TO SECURITY", onPressed: _nextStep),
            const SizedBox(height: 40),
            _buildSocialSection(),
          ],
        ),
      ),
    );
  }

  // 🏛️ SECTION 2: Business & Security
  Widget _buildSecondSection() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 28.0),
      child: Form(
        key: _formKey2,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            _buildHeading("Security Protocol", "02 Business & Access"),
            const SizedBox(height: 32),
            _sectionHeader("Business Hub", "HUB"),
            const FlurziTextField(label: "Street Address", hint: "Location details", prefixIcon: Icons.location_city_rounded),
            const SizedBox(height: 32),
            _sectionHeader("Security", "PASS"),
            FlurziTextField(
              label: "Access Password",
              hint: "••••••••",
              controller: _passwordController,
              isPassword: _obscurePassword,
              prefixIcon: Icons.lock_person_rounded,
              suffixIcon: IconButton(
                icon: Icon(_obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined, size: 18),
                onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
              ),
            ),
            const SizedBox(height: 20),
            FlurziTextField(
              label: "Verify Password",
              hint: "••••••••",
              controller: _confirmPasswordController,
              isPassword: _obscureConfirm,
              prefixIcon: Icons.verified_user_rounded,
              suffixIcon: IconButton(
                icon: Icon(_obscureConfirm ? Icons.visibility_off_outlined : Icons.visibility_outlined, size: 18),
                onPressed: () => setState(() => _obscureConfirm = !_obscureConfirm),
              ),
            ),
            const SizedBox(height: 60),
            FlurziButton(text: "INITIALIZE ACCOUNT", onPressed: _handleRegistration),
            const SizedBox(height: 40),
            _buildFooter(context),
          ],
        ),
      ),
    );
  }

  // --- 🏛️ SHARED UI HELPERS ---

  Widget _buildHeading(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 34, fontWeight: FontWeight.w900, color: AppColors.textPrimary, letterSpacing: -1.2),
        ),
        const SizedBox(height: 8),
        Text(
          subtitle.toUpperCase(),
          style: TextStyle(fontSize: 11, color: AppColors.primary, fontWeight: FontWeight.w900, letterSpacing: 2.0),
        ),
      ],
    );
  }

  Widget _buildStepProgress() {
    return Container(
      margin: const EdgeInsets.only(top: 10, bottom: 20),
      child: Row(
        children: List.generate(2, (index) {
          bool isActive = index <= _currentStep;
          return Expanded(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              margin: EdgeInsets.only(right: index == 0 ? 8 : 0),
              height: 4,
              decoration: BoxDecoration(
                color: isActive ? AppColors.primary : AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildBackgroundElements() {
    return Stack(
      children: [
        Positioned(top: -150, right: -100, child: _blurSphere(AppColors.primary.withOpacity(0.07), 450)),
        Positioned(bottom: -100, left: -100, child: _blurSphere(AppColors.primary.withOpacity(0.03), 300)),
      ],
    );
  }

  Widget _sectionHeader(String title, String tag) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.08), borderRadius: BorderRadius.circular(4)),
            child: Text(tag, style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: AppColors.primary)),
          ),
          const SizedBox(width: 12),
          Text(title.toUpperCase(), style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1.5)),
          const SizedBox(width: 12),
          Expanded(child: Divider(color: AppColors.textSecondary.withOpacity(0.05))),
        ],
      ),
    );
  }

  Widget _buildSocialSection() {
    return Column(
      children: [
        Center(child: Text("SECURE SOCIAL CONNECT", style: TextStyle(color: AppColors.textSecondary.withOpacity(0.4), fontSize: 9, fontWeight: FontWeight.w900, letterSpacing: 2))),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _socialCard(Icons.g_mobiledata_rounded, Colors.redAccent),
            const SizedBox(width: 20),
            _socialCard(Icons.apple_rounded, Colors.black),
          ],
        ),
      ],
    );
  }

  Widget _socialCard(IconData icon, Color color) {
    return Container(
      height: 56, width: 80,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: AppColors.surface,
          border: Border.all(color: AppColors.textSecondary.withOpacity(0.08))
      ),
      child: Icon(icon, color: color, size: 28),
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Center(
      child: Column(
        children: [
          const Text("By initializing, you accept our", style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
          const SizedBox(height: 4),
          Text("Service Terms & Privacy Protocol", style: TextStyle(color: AppColors.primary.withOpacity(0.8), fontSize: 11, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _blurSphere(Color color, double size) => Container(width: size, height: size, decoration: BoxDecoration(color: color, shape: BoxShape.circle));
}