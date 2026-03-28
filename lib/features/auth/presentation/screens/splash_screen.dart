// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:flurzi_market/core/constants/app_colors.dart';
//
// class SplashScreen extends StatefulWidget {
//   const SplashScreen({super.key});
//
//   @override
//   State<SplashScreen> createState() => _SplashScreenState();
// }
//
// class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//   late Animation<double> _fadeAnimation;
//
//   @override
//   void initState() {
//     super.initState();
//
//     // 6.1: Setup initialization animation
//     _controller = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 1500),
//     );
//     _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
//
//     _controller.forward();
//     _navigateToNext();
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   void _navigateToNext() async {
//     // 6.2: System Initialization Delay
//     // In a real app, this is where you'd check Auth state or load local cache
//     await Future.delayed(const Duration(seconds: 3));
//
//     if (!mounted) return;
//
//     // Logic: Routing to Welcome (6.3) or Home (7.1) based on session
//     context.go('/welcome');
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       body: FadeTransition(
//         opacity: _fadeAnimation,
//         child: Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               // 6.1: Branding Anchor with Hero tag for smooth transition
//               Hero(
//                 tag: 'app_logo',
//                 child: Container(
//                   padding: const EdgeInsets.all(24),
//                   decoration: BoxDecoration(
//                     color: AppColors.primary.withOpacity(0.1),
//                     shape: BoxShape.circle,
//                   ),
//                   child: const Icon(
//                     Icons.bolt_rounded,
//                     size: 80,
//                     color: AppColors.primary,
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 32),
//               const Text(
//                 "FLURZI",
//                 style: TextStyle(
//                   fontSize: 24,
//                   fontWeight: FontWeight.w900,
//                   letterSpacing: 4,
//                   color: AppColors.textPrimary,
//                 ),
//               ),
//               const SizedBox(height: 48),
//               // Minimalist Tech Loader
//               const SizedBox(
//                 width: 40,
//                 height: 2,
//                 child: LinearProgressIndicator(
//                   backgroundColor: Colors.transparent,
//                   valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();

    // 🚦 Start the System Audit
    _performSystemAudit();
  }

  Future<void> _performSystemAudit() async {
    // 1. Minimum Branding visibility
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    // --- 🏛️ PRE-LOGIN LOGIC GATE (Screens 2, 14, 15, 16) ---

    // TODO: Connect to ConnectivityPlus/InternetAddress check
    bool isNetworkAvailable = true;
    if (!isNetworkAvailable) {
      context.go('/network-check'); // Screen 2
      return;
    }

    // TODO: Connect to Firebase Remote Config / API for versioning
    bool isUpdateRequired = false;
    if (isUpdateRequired) {
      context.go('/update-required'); // Screen 15
      return;
    }

    // TODO: Geo-fencing check (Screen 16)
    bool isRegionSupported = true;
    if (!isRegionSupported) {
      context.go('/blocked-region');
      return;
    }

    // --- 🏛️ AUTH STATE CHECK (Screens 3, 17, 18) ---

    // Mocking an Account Status check
    String accountStatus = "active"; // active, suspended, terminated

    if (accountStatus == "suspended") {
      context.go('/account-suspended'); // Screen 17
      return;
    } else if (accountStatus == "terminated") {
      context.go('/account-terminated'); // Screen 18
      return;
    }

    // Final Gate: Navigate to Welcome or Dashboard
    // In a real app, check if token exists in FlutterSecureStorage
    context.go('/welcome'); // Screen 3
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Hero(
                tag: 'app_logo',
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.bolt_rounded, size: 80, color: AppColors.primary),
                ),
              ),
              const SizedBox(height: 32),
              const Text(
                "FLURZI",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 4,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 60),
              const SizedBox(
                width: 40,
                height: 2,
                child: LinearProgressIndicator(
                  backgroundColor: Colors.transparent,
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}