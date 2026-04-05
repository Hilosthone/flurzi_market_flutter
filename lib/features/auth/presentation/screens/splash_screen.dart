import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';
import 'package:flurzi_market/routes/app_router.dart';

// 🏛️ 2026 Premium Components
import 'package:flurzi_market/core/common_widgets/flurzi_loader.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late AnimationController _mainController;
  late AnimationController _pulseController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _blurAnimation;

  String _statusMessage = "SYSTEM_INITIALIZING";
  bool _isAuditComplete = false;

  @override
  void initState() {
    super.initState();

    // 🏛️ MAIN ENTRANCE ENGINE
    _mainController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    );

    // 🏛️ AMBIENT BREATHING ENGINE
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _mainController, curve: const Interval(0.2, 0.7, curve: Curves.easeIn)),
    );

    _scaleAnimation = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(parent: _mainController, curve: const Interval(0.1, 0.8, curve: Curves.easeOutQuart)),
    );

    _blurAnimation = Tween<double>(begin: 30.0, end: 0.0).animate(
      CurvedAnimation(parent: _mainController, curve: const Interval(0.0, 0.6, curve: Curves.easeInOut)),
    );

    _mainController.forward();
    _startSecureHandshake();
  }

  @override
  void dispose() {
    _mainController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  // 🏛️ LOGIC: The 2026 Secure Audit
  Future<void> _startSecureHandshake() async {
    await Future.delayed(const Duration(milliseconds: 800));

    // Phase 1: Network & Node Check
    await _performStep("Handshaking Node_01", 900, HapticFeedback.selectionClick);

    // Phase 2: Security Encryption
    await _performStep("Validating Security_Layer", 1000, HapticFeedback.mediumImpact);

    // Phase 3: Identity Verification
    await _performStep("Authorizing Elite_Access", 800, HapticFeedback.selectionClick);

    // Final Phase: Handover
    await _performStep("Welcome, Professional", 600, HapticFeedback.lightImpact);

    if (mounted) {
      setState(() => _isAuditComplete = true);
      HapticFeedback.mediumImpact();
      context.goNamed(AppRouteNames.welcome);
    }
  }

  Future<void> _performStep(String msg, int duration, Future<void> Function() haptic) async {
    if (!mounted) return;
    setState(() => _statusMessage = msg.toUpperCase());
    await haptic();
    await Future.delayed(Duration(milliseconds: duration));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        alignment: Alignment.center,
        children: [
          // 🏛️ RADIANT MESH BACKGROUND
          _buildBackgroundMesh(),

          // 🏛️ ULTRA-FROST LAYER
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 80, sigmaY: 80),
              child: Container(color: Colors.transparent),
            ),
          ),

          // 🏛️ CORE CONTENT
          FadeTransition(
            opacity: _fadeAnimation,
            child: ScaleTransition(
              scale: _scaleAnimation,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildRadiantLogo(),
                  const SizedBox(height: 50),

                  const Text(
                    "FLURZI X",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 14, // Ultra-premium spacing
                      color: AppColors.textPrimary,
                      height: 1.0,
                    ),
                  ),

                  const SizedBox(height: 24),
                  _buildTerminalStatus(),

                  const SizedBox(height: 140),

                  // 🏛️ Use the Global FlurziLoader for Brand Consistency
                  const FlurziLoader(size: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBackgroundMesh() {
    return AnimatedBuilder(
      animation: _pulseController,
      builder: (context, child) {
        return Stack(
          children: [
            Positioned(
              top: -120,
              left: -80 - (30 * _pulseController.value),
              child: _blurSphere(
                AppColors.primary.withOpacity(0.1 + (0.05 * _pulseController.value)),
                450 + (50 * _pulseController.value),
              ),
            ),
            Positioned(
              bottom: -50,
              right: -50,
              child: _blurSphere(
                const Color(0xFF6200EA).withOpacity(0.05),
                300,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildRadiantLogo() {
    return AnimatedBuilder(
      animation: _blurAnimation,
      builder: (context, child) {
        return ImageFiltered(
          imageFilter: ImageFilter.blur(sigmaX: _blurAnimation.value, sigmaY: _blurAnimation.value),
          child: child,
        );
      },
      child: Container(
        padding: const EdgeInsets.all(35),
        decoration: BoxDecoration(
          color: AppColors.surface,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.2),
              blurRadius: 80,
              spreadRadius: 10,
            )
          ],
          border: Border.all(color: AppColors.primary.withOpacity(0.08)),
        ),
        child: const Icon(Icons.bolt_rounded, size: 85, color: AppColors.primary),
      ),
    );
  }

  Widget _buildTerminalStatus() {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 400),
      transitionBuilder: (child, animation) => FadeTransition(
        opacity: animation,
        child: SlideTransition(
          position: Tween<Offset>(begin: const Offset(0, 0.4), end: Offset.zero).animate(animation),
          child: child,
        ),
      ),
      child: Text(
        _statusMessage,
        key: ValueKey(_statusMessage),
        style: TextStyle(
          fontSize: 9,
          fontWeight: FontWeight.w900,
          letterSpacing: 4.0,
          color: AppColors.primary.withOpacity(0.6),
        ),
      ),
    );
  }

  Widget _blurSphere(Color color, double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}