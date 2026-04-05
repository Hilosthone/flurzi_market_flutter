// import 'dart:ui';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:go_router/go_router.dart';
// import 'package:flurzi_market/core/constants/app_colors.dart';
// import 'package:flurzi_market/routes/app_router.dart';
//
// // 🏛️ 2026 Premium Components
// import 'package:flurzi_market/core/common_widgets/loading_overlay.dart';
//
// class WelcomeScreen extends StatefulWidget {
//   const WelcomeScreen({super.key});
//
//   @override
//   State<WelcomeScreen> createState() => _WelcomeScreenState();
// }
//
// class _WelcomeScreenState extends State<WelcomeScreen> with TickerProviderStateMixin {
//   AnimationController? _fadeController;
//   AnimationController? _pulseController;
//
//   // 🏛️ New: Entry Handshake State
//   bool _isInitializing = false;
//
//   @override
//   void initState() {
//     super.initState();
//
//     _fadeController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 1500),
//     )..forward();
//
//     _pulseController = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 4),
//     )..repeat(reverse: true);
//   }
//
//   @override
//   void dispose() {
//     _fadeController?.dispose();
//     _pulseController?.dispose();
//     super.dispose();
//   }
//
//   // 🏛️ Logic: Secure Navigation Handshake
//   Future<void> _handleNavigation(String routeName, DeviceHighlight haptic) async {
//     setState(() => _isInitializing = true);
//
//     // Execute Haptic Protocol
//     if (haptic == DeviceHighlight.heavy) {
//       HapticFeedback.heavyImpact();
//     } else {
//       HapticFeedback.mediumImpact();
//     }
//
//     // Simulate "Ecosystem Handshake" (0.8s for premium feel)
//     await Future.delayed(const Duration(milliseconds: 800));
//
//     if (mounted) {
//       setState(() => _isInitializing = false);
//       context.pushNamed(routeName);
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     if (_pulseController == null || _fadeController == null) return const SizedBox.shrink();
//
//     return Stack(
//       children: [
//         Scaffold(
//           backgroundColor: AppColors.background,
//           body: Stack(
//             children: [
//               // 🏛️ PULSING MESH ENGINE
//               AnimatedBuilder(
//                 animation: _pulseController!,
//                 builder: (context, child) {
//                   return Stack(
//                     children: [
//                       Positioned(
//                         top: -50 - (30 * _pulseController!.value),
//                         right: -50,
//                         child: _blurSphere(
//                           AppColors.primary.withOpacity(0.18 + (0.05 * _pulseController!.value)),
//                           480 + (40 * _pulseController!.value),
//                         ),
//                       ),
//                       Positioned(
//                         bottom: 100,
//                         left: -100 + (20 * _pulseController!.value),
//                         child: _blurSphere(
//                           const Color(0xFF6200EA).withOpacity(0.12),
//                           380,
//                         ),
//                       ),
//                     ],
//                   );
//                 },
//               ),
//
//               Positioned.fill(
//                 child: BackdropFilter(
//                   filter: ImageFilter.blur(sigmaX: 90, sigmaY: 90),
//                   child: Container(color: Colors.transparent),
//                 ),
//               ),
//
//               SafeArea(
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 40.0),
//                   child: Column(
//                     children: [
//                       const Spacer(flex: 3),
//                       _animateItem(delay: 0.2, child: Hero(tag: 'app_logo', child: _buildGlowingLogo())),
//                       const SizedBox(height: 44),
//                       _animateItem(
//                         delay: 0.4,
//                         child: Column(
//                           children: [
//                             const Text(
//                               "Flurzi X",
//                               style: TextStyle(
//                                 fontSize: 68, fontWeight: FontWeight.w900,
//                                 color: AppColors.textPrimary, letterSpacing: -5.5, height: 0.9,
//                               ),
//                             ),
//                             const SizedBox(height: 14),
//                             _buildStatusBadge(),
//                           ],
//                         ),
//                       ),
//                       const SizedBox(height: 32),
//                       _animateItem(
//                         delay: 0.5,
//                         child: Text(
//                           "The premium ecosystem for modern professionals to trade, learn, and scale.",
//                           textAlign: TextAlign.center,
//                           style: TextStyle(
//                             fontSize: 15, color: AppColors.textSecondary.withOpacity(0.8),
//                             height: 1.6, fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                       ),
//                       const Spacer(flex: 5),
//
//                       // 🏛️ ACTION HUB
//                       _animateItem(
//                         delay: 0.7,
//                         child: _buildCenteredButton(
//                           label: "CREATE ACCOUNT",
//                           isPrimary: true,
//                           onTap: () => _handleNavigation(AppRouteNames.createAccount, DeviceHighlight.heavy),
//                         ),
//                       ),
//                       const SizedBox(height: 18),
//                       _animateItem(
//                         delay: 0.8,
//                         child: _buildCenteredButton(
//                           label: "SIGN IN",
//                           isPrimary: false,
//                           onTap: () => _handleNavigation(AppRouteNames.signIn, DeviceHighlight.medium),
//                         ),
//                       ),
//
//                       const SizedBox(height: 48),
//                       _animateItem(delay: 1.0, child: const _PremiumFooter()),
//                       const SizedBox(height: 12),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//
//         // 🏛️ 2026 GLASS OVERLAY (Matches Cart Flow)
//         if (_isInitializing)
//           const FlurziOverlay(message: "INITIALIZING ECOSYSTEM"),
//       ],
//     );
//   }
//
//   // --- 🏛️ COMPONENT BUILDERS (Unchanged functionality, optimized structure) ---
//
//   Widget _buildCenteredButton({required String label, required bool isPrimary, required VoidCallback onTap}) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         height: 64,
//         width: double.infinity,
//         alignment: Alignment.center,
//         decoration: BoxDecoration(
//           color: isPrimary ? AppColors.primary : AppColors.surface.withOpacity(0.4),
//           borderRadius: BorderRadius.circular(22),
//           border: isPrimary ? null : Border.all(color: AppColors.textSecondary.withOpacity(0.15)),
//           boxShadow: isPrimary ? [
//             BoxShadow(
//               color: AppColors.primary.withOpacity(0.45),
//               blurRadius: 30, spreadRadius: -8, offset: const Offset(0, 15),
//             )
//           ] : [],
//         ),
//         child: Text(
//           label,
//           style: TextStyle(
//             color: isPrimary ? Colors.white : AppColors.textPrimary,
//             fontSize: 13, fontWeight: FontWeight.w900, letterSpacing: 2.2,
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildGlowingLogo() {
//     return Container(
//       padding: const EdgeInsets.all(26),
//       decoration: BoxDecoration(
//         shape: BoxShape.circle,
//         color: AppColors.surface,
//         boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.25), blurRadius: 45, spreadRadius: 8)],
//         border: Border.all(color: AppColors.primary.withOpacity(0.05)),
//       ),
//       child: const Icon(Icons.bolt_rounded, size: 68, color: AppColors.primary),
//     );
//   }
//
//   Widget _buildStatusBadge() {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 7),
//       decoration: BoxDecoration(
//         color: AppColors.primary.withOpacity(0.08),
//         borderRadius: BorderRadius.circular(30),
//         border: Border.all(color: AppColors.primary.withOpacity(0.15)),
//       ),
//       child: const Text(
//         "ELITE MARKETPLACE",
//         style: TextStyle(fontSize: 9, fontWeight: FontWeight.w900, color: AppColors.primary, letterSpacing: 4.5),
//       ),
//     );
//   }
//
//   Widget _animateItem({required double delay, required Widget child}) {
//     return FadeTransition(
//       opacity: CurvedAnimation(parent: _fadeController!, curve: Interval(delay, 1.0, curve: Curves.easeIn)),
//       child: SlideTransition(
//         position: Tween<Offset>(begin: const Offset(0, 0.08), end: Offset.zero).animate(
//           CurvedAnimation(parent: _fadeController!, curve: Interval(delay, 1.0, curve: Curves.easeOutQuart)),
//         ),
//         child: child,
//       ),
//     );
//   }
//
//   Widget _blurSphere(Color color, double size) => Container(width: size, height: size, decoration: BoxDecoration(color: color, shape: BoxShape.circle));
// }
//
// // 🏛️ Supporting Enums
// enum DeviceHighlight { medium, heavy }
//
// class _PremiumFooter extends StatelessWidget {
//   const _PremiumFooter();
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Text(
//           "ENCRYPTED ACCESS ONLY",
//           style: TextStyle(color: AppColors.textSecondary.withOpacity(0.25), fontSize: 9, fontWeight: FontWeight.w900, letterSpacing: 3.5),
//         ),
//         const SizedBox(height: 18),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [_link("LEGAL"), _dot(), _link("PRIVACY"), _dot(), _link("TERMS")],
//         ),
//       ],
//     );
//   }
//
//   Widget _link(String label) => Text(label, style: TextStyle(color: AppColors.primary.withOpacity(0.6), fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1.2));
//   Widget _dot() => Padding(padding: const EdgeInsets.symmetric(horizontal: 22), child: Container(width: 3.5, height: 3.5, decoration: BoxDecoration(color: AppColors.textSecondary.withOpacity(0.15), shape: BoxShape.circle)));
// }






import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';
import 'package:flurzi_market/routes/app_router.dart';
import 'package:flurzi_market/core/common_widgets/loading_overlay.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> with TickerProviderStateMixin {
  final PageController _pageController = PageController();
  AnimationController? _pulseController;
  bool _isInitializing = false;
  int _currentPage = 0;

  // 🏛️ 2026 Product-Specific Slides
  final List<Map<String, dynamic>> _onboardingData = [
    {
      "title": "MANDATORY\nPURPOSE",
      "subtitle": "Choose your path: Discover as a Buyer or Fulfill as a Seller. One ecosystem, two distinct experiences.",
      "icon": Icons.vignette_rounded,
      "accent": const Color(0xFF00E5FF), // Cyan
    },
    {
      "title": "TIME-BASED\nECONOMY",
      "subtitle": "Every minute counts. 1 FLC per minute of active engagement ensures a high-value, intent-driven marketplace.",
      "icon": Icons.hourglass_empty_rounded,
      "accent": const Color(0xFFFFD600), // Gold
    },
    {
      "title": "SYSTEM\nGENERATED",
      "subtitle": "Tasks aren't requested; they're earned. Repeated buyer demand triggers high-reward FLC tasks for sellers.",
      "icon": Icons.hub_rounded,
      "accent": const Color(0xFF6200EA), // Deep Purple
    }
  ];

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pageController.dispose();
    _pulseController?.dispose();
    super.dispose();
  }

  Future<void> _handleNavigation(String routeName) async {
    setState(() => _isInitializing = true);
    HapticFeedback.heavyImpact();
    await Future.delayed(const Duration(milliseconds: 800));
    if (mounted) {
      setState(() => _isInitializing = false);
      context.pushNamed(routeName);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          backgroundColor: AppColors.background,
          body: Stack(
            children: [
              _buildMeshBackground(),
              SafeArea(
                child: Column(
                  children: [
                    _buildTopBar(),
                    Expanded(
                      child: PageView.builder(
                        controller: _pageController,
                        onPageChanged: (index) => setState(() => _currentPage = index),
                        itemCount: _onboardingData.length,
                        itemBuilder: (context, index) {
                          return _buildSlide(
                            icon: _onboardingData[index]['icon'],
                            title: _onboardingData[index]['title'],
                            subtitle: _onboardingData[index]['subtitle'],
                            accentColor: _onboardingData[index]['accent'],
                          );
                        },
                      ),
                    ),
                    _buildBottomControls(),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (_isInitializing) const FlurziOverlay(message: "INITIALIZING ECOSYSTEM"),
      ],
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildStatusBadge(),
          TextButton(
            onPressed: () => _handleNavigation(AppRouteNames.signIn),
            child: Text(
              "SKIP",
              style: TextStyle(
                color: AppColors.textSecondary.withOpacity(0.4),
                fontSize: 10,
                fontWeight: FontWeight.w900,
                letterSpacing: 2.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSlide({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color accentColor
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildPremiumIcon(icon, accentColor),
          const SizedBox(height: 54),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 54,
              fontWeight: FontWeight.w900,
              color: AppColors.textPrimary,
              letterSpacing: -4.5,
              height: 0.85,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary.withOpacity(0.6),
              height: 1.6,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // 🏛️ CUSTOM PREMIUM ICON BUILDER
  Widget _buildPremiumIcon(IconData icon, Color accent) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Outer Glow
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(color: accent.withOpacity(0.15), blurRadius: 40, spreadRadius: 10),
            ],
          ),
        ),
        // Glass Circle
        ClipRRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.03),
                border: Border.all(color: Colors.white.withOpacity(0.05)),
              ),
              child: Icon(icon, size: 52, color: accent),
            ),
          ),
        ),
        // Secondary Icon shadow (Floating effect)
        Positioned(
          top: 0,
          right: 0,
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: accent.withOpacity(0.1),
              border: Border.all(color: accent.withOpacity(0.2)),
            ),
            child: Icon(Icons.bolt_rounded, size: 12, color: accent),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomControls() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(40, 0, 40, 40),
      child: Column(
        children: [
          SmoothPageIndicator(
            controller: _pageController,
            count: 3,
            effect: ExpandingDotsEffect(
              activeDotColor: _onboardingData[_currentPage]['accent'],
              dotColor: AppColors.textSecondary.withOpacity(0.1),
              dotHeight: 4,
              dotWidth: 8,
              expansionFactor: 4,
              spacing: 8,
            ),
          ),
          const SizedBox(height: 48),
          _buildActionButton(
            label: _currentPage == 2 ? "ENTER ECOSYSTEM" : "NEXT MODULE",
            isPrimary: true,
            onTap: () {
              if (_currentPage < 2) {
                _pageController.nextPage(
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.easeOutQuart,
                );
              } else {
                _handleNavigation(AppRouteNames.signIn);
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({required String label, required bool isPrimary, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 64,
        width: double.infinity,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isPrimary ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(22),
          boxShadow: isPrimary ? [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.25),
              blurRadius: 30, offset: const Offset(0, 12),
            )
          ] : [],
        ),
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w900,
            letterSpacing: 2.2,
          ),
        ),
      ),
    );
  }

  Widget _buildMeshBackground() {
    return AnimatedBuilder(
      animation: _pulseController!,
      builder: (context, child) {
        return Stack(
          children: [
            Positioned(
              top: -150,
              right: -100,
              child: _blurSphere(
                  _onboardingData[_currentPage]['accent'].withOpacity(0.12),
                  500 + (30 * _pulseController!.value)
              ),
            ),
            Positioned(
              bottom: -100,
              left: -100,
              child: _blurSphere(
                  const Color(0xFF6200EA).withOpacity(0.08),
                  400
              ),
            ),
            Positioned.fill(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 90, sigmaY: 90),
                child: Container(color: Colors.transparent),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildStatusBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: _onboardingData[_currentPage]['accent'].withOpacity(0.05),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: _onboardingData[_currentPage]['accent'].withOpacity(0.1)),
      ),
      child: Text(
        "FLURZI X ELITE MARKETPLACE",
        style: TextStyle(
            fontSize: 8,
            fontWeight: FontWeight.w900,
            color: _onboardingData[_currentPage]['accent'],
            letterSpacing: 3.0
        ),
      ),
    );
  }

  Widget _blurSphere(Color color, double size) => Container(width: size, height: size, decoration: BoxDecoration(color: color, shape: BoxShape.circle));
}