// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
//
// // --- FEATURE: AUTH & SYSTEM (Section 6) ---
// import 'package:flurzi_market/features/auth/presentation/screens/splash_screen.dart';
// import 'package:flurzi_market/features/auth/presentation/screens/network_check_screen.dart';
// import 'package:flurzi_market/features/auth/presentation/screens/welcome_screen.dart';
// import 'package:flurzi_market/features/auth/presentation/screens/create_account_screen.dart';
// import 'package:flurzi_market/features/auth/presentation/screens/sign_in_screen.dart';
// import 'package:flurzi_market/features/auth/presentation/screens/forgot_password_request_screen.dart';
// import 'package:flurzi_market/features/auth/presentation/screens/password_reset_code_screen.dart';
// import 'package:flurzi_market/features/auth/presentation/screens/create_new_password_screen.dart';
// import 'package:flurzi_market/features/auth/presentation/screens/phone_verification_screen.dart';
// import 'package:flurzi_market/features/auth/presentation/screens/resend_limit_screen.dart';
// import 'package:flurzi_market/features/auth/presentation/screens/terms_of_service_screen.dart';
// import 'package:flurzi_market/features/auth/presentation/screens/privacy_policy_screen.dart';
// import 'package:flurzi_market/features/auth/presentation/screens/community_guidelines_screen.dart';
// import 'package:flurzi_market/features/auth/presentation/screens/maintenance_notice_screen.dart';
// import 'package:flurzi_market/features/auth/presentation/screens/app_update_screen.dart';
// import 'package:flurzi_market/features/auth/presentation/screens/blocked_region_screen.dart';
// import 'package:flurzi_market/features/auth/presentation/screens/account_suspended_screen.dart';
// import 'package:flurzi_market/features/auth/presentation/screens/account_terminated_screen.dart';
//
// // --- FEATURE: HOME & ENTRY (Section 7) ---
// import 'package:flurzi_market/features/home/presentation/screens/auth_transition_screen.dart';
// import 'package:flurzi_market/features/home/presentation/screens/purpose_selection_screen.dart';
// import 'package:flurzi_market/features/home/presentation/screens/buyer_home_screen.dart';
// import 'package:flurzi_market/features/home/presentation/screens/seller_home_screen.dart';
// import 'package:flurzi_market/features/home/presentation/screens/learning_home_screen.dart';
// import 'package:flurzi_market/features/home/presentation/screens/help_support_screen.dart';
//
// class AppRouteNames {
//   static const String splash = 'splash';
//   static const String networkCheck = 'network_check';
//   static const String welcome = 'welcome';
//   static const String signIn = 'sign_in';
//   static const String createAccount = 'create_account';
//   static const String forgotPassword = 'forgot_password';
//   static const String passwordResetCode = 'password_reset_code';
//   static const String createNewPassword = 'create_new_password';
//   static const String phoneVerification = 'phone_verification';
//   static const String resendLimit = 'resend_limit';
//   static const String guidelines = 'guidelines';
//   static const String terms = 'terms';
//   static const String privacy = 'privacy';
//   static const String maintenance = 'maintenance';
//   static const String appUpdate = 'app_update';
//   static const String blockedRegion = 'blocked_region';
//   static const String suspended = 'suspended';
//   static const String terminated = 'terminated';
//
//   static const String authTransition = 'auth_transition';
//   static const String purposeSelection = 'purpose_selection';
//   static const String buyerHome = 'buyer_home';
//   static const String sellerHome = 'seller_home';
//   static const String learningHome = 'learning_home';
//   static const String support = 'support';
// }
//
// class AppRouter {
//   static final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();
//
//   static final GoRouter router = GoRouter(
//     navigatorKey: rootNavigatorKey,
//     initialLocation: '/splash',
//     debugLogDiagnostics: true,
//
//     errorBuilder: (context, state) => Scaffold(
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Icon(Icons.error_outline_rounded, color: Colors.red, size: 48),
//             const SizedBox(height: 16),
//             Text("Route missing: ${state.uri.path}"),
//             TextButton(
//               onPressed: () => context.goNamed(AppRouteNames.splash),
//               child: const Text("Return to Safety"),
//             ),
//           ],
//         ),
//       ),
//     ),
//
//     routes: [
//       // --- SECTION 6: SYSTEM & AUTH ---
//       _route('/splash', AppRouteNames.splash, const SplashScreen()),
//       _route('/network-check', AppRouteNames.networkCheck, const NetworkCheckScreen()),
//
//       // Welcome uses NoTransition for "Instant Load" feel
//       GoRoute(
//         path: '/welcome',
//         name: AppRouteNames.welcome,
//         pageBuilder: (context, state) => const NoTransitionPage(child: WelcomeScreen()),
//       ),
//
//       _route('/create-account', AppRouteNames.createAccount, const CreateAccountScreen()),
//       _route('/sign-in', AppRouteNames.signIn, const SignInScreen()),
//       _route('/forgot-password', AppRouteNames.forgotPassword, const ForgotPasswordRequestScreen()),
//       _route('/password-reset-code', AppRouteNames.passwordResetCode, const PasswordResetCodeScreen()),
//       _route('/create-new-password', AppRouteNames.createNewPassword, const CreateNewPasswordScreen()),
//       _route('/phone-verification', AppRouteNames.phoneVerification, const PhoneVerificationScreen()),
//       _route('/resend-limit', AppRouteNames.resendLimit, const ResendLimitScreen()),
//       _route('/terms', AppRouteNames.terms, const TermsOfServiceScreen()),
//       _route('/privacy', AppRouteNames.privacy, const PrivacyPolicyScreen()),
//       _route('/community-guidelines', AppRouteNames.guidelines, const CommunityGuidelinesScreen()),
//       _route('/maintenance', AppRouteNames.maintenance, const MaintenanceNoticeScreen()),
//       _route('/app-update', AppRouteNames.appUpdate, const AppUpdateScreen()),
//       _route('/blocked-region', AppRouteNames.blockedRegion, const BlockedRegionScreen()),
//       _route('/suspended', AppRouteNames.suspended, const AccountSuspendedScreen()),
//       _route('/terminated', AppRouteNames.terminated, const AccountTerminatedScreen()),
//
//       // --- SECTION 7: AUTHENTICATED ENTRY ---
//       GoRoute(
//         path: '/home',
//         redirect: (context, state) => '/auth-transition',
//       ),
//
//       GoRoute(
//         path: '/auth-transition',
//         name: AppRouteNames.authTransition,
//         pageBuilder: (context, state) => CustomTransitionPage(
//           child: const AuthTransitionScreen(),
//           transitionsBuilder: (context, animation, secondaryAnimation, child) {
//             return FadeTransition(opacity: animation, child: child);
//           },
//         ),
//       ),
//
//       _route('/purpose-selection', AppRouteNames.purposeSelection, const PurposeSelectionScreen()),
//       _route('/buyer-home', AppRouteNames.buyerHome, const BuyerHomeScreen()),
//       _route('/seller-home', AppRouteNames.sellerHome, const SellerHomeScreen()),
//       _route('/learning-home', AppRouteNames.learningHome, const LearningHomeScreen()),
//       _route('/support', AppRouteNames.support, const HelpSupportScreen()),
//     ],
//   );
//
//   // Helper to keep the route list clean
//   static GoRoute _route(String path, String name, Widget child) {
//     return GoRoute(
//       path: path,
//       name: name,
//       builder: (context, state) => child,
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// --- FEATURE: AUTH & SYSTEM (Section 6) ---
import 'package:flurzi_market/features/auth/presentation/screens/splash_screen.dart';
import 'package:flurzi_market/features/auth/presentation/screens/network_check_screen.dart';
import 'package:flurzi_market/features/auth/presentation/screens/welcome_screen.dart';
import 'package:flurzi_market/features/auth/presentation/screens/create_account_screen.dart';
import 'package:flurzi_market/features/auth/presentation/screens/sign_in_screen.dart';
import 'package:flurzi_market/features/auth/presentation/screens/forgot_password_request_screen.dart';
import 'package:flurzi_market/features/auth/presentation/screens/password_reset_code_screen.dart';
import 'package:flurzi_market/features/auth/presentation/screens/create_new_password_screen.dart';
import 'package:flurzi_market/features/auth/presentation/screens/phone_verification_screen.dart';
import 'package:flurzi_market/features/auth/presentation/screens/resend_limit_screen.dart';
import 'package:flurzi_market/features/auth/presentation/screens/terms_of_service_screen.dart';
import 'package:flurzi_market/features/auth/presentation/screens/privacy_policy_screen.dart';
import 'package:flurzi_market/features/auth/presentation/screens/community_guidelines_screen.dart';
import 'package:flurzi_market/features/auth/presentation/screens/maintenance_notice_screen.dart';
import 'package:flurzi_market/features/auth/presentation/screens/app_update_screen.dart';
import 'package:flurzi_market/features/auth/presentation/screens/blocked_region_screen.dart';
import 'package:flurzi_market/features/auth/presentation/screens/account_suspended_screen.dart';
import 'package:flurzi_market/features/auth/presentation/screens/account_terminated_screen.dart';

// --- FEATURE: HOME & ENTRY (Section 7) ---
import 'package:flurzi_market/features/home/presentation/screens/auth_transition_screen.dart';
import 'package:flurzi_market/features/home/presentation/screens/purpose_selection_screen.dart';
import 'package:flurzi_market/features/home/presentation/screens/buyer_home_screen.dart';
import 'package:flurzi_market/features/home/presentation/screens/seller_home_screen.dart';
import 'package:flurzi_market/features/home/presentation/screens/learning_home_screen.dart';
import 'package:flurzi_market/features/home/presentation/screens/help_support_screen.dart';

// 🏛️ NEW IMPORTS: ACCOUNT & SETTINGS
import 'package:flurzi_market/features/profile/presentation/screens/profile_screen.dart';
import 'package:flurzi_market/features/notifications/presentation/screens/notification_screen.dart';
import 'package:flurzi_market/features/settings/presentation/screens/settings_screen.dart';

class AppRouteNames {
  static const String splash = 'splash';
  static const String networkCheck = 'network_check';
  static const String welcome = 'welcome';
  static const String signIn = 'sign_in';
  static const String createAccount = 'create_account';
  static const String forgotPassword = 'forgot_password';
  static const String passwordResetCode = 'password_reset_code';
  static const String createNewPassword = 'create_new_password';
  static const String phoneVerification = 'phone_verification';
  static const String resendLimit = 'resend_limit';
  static const String guidelines = 'guidelines';
  static const String terms = 'terms';
  static const String privacy = 'privacy';
  static const String maintenance = 'maintenance';
  static const String appUpdate = 'app_update';
  static const String blockedRegion = 'blocked_region';
  static const String suspended = 'suspended';
  static const String terminated = 'terminated';

  static const String authTransition = 'auth_transition';
  static const String purposeSelection = 'purpose_selection';
  static const String buyerHome = 'buyer_home';
  static const String sellerHome = 'seller_home';
  static const String learningHome = 'learning_home';
  static const String support = 'support';

  // 🏛️ NEW ROUTE NAMES
  static const String profile = 'profile';
  static const String notifications = 'notifications';
  static const String settings = 'settings';
}

class AppRouter {
  static final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

  static final GoRouter router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: '/splash',
    debugLogDiagnostics: true,

    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline_rounded, color: Colors.red, size: 48),
            const SizedBox(height: 16),
            Text("Route missing: ${state.uri.path}"),
            TextButton(
              onPressed: () => context.goNamed(AppRouteNames.splash),
              child: const Text("Return to Safety"),
            ),
          ],
        ),
      ),
    ),

    routes: [
      // --- SECTION 6: SYSTEM & AUTH ---
      _route('/splash', AppRouteNames.splash, const SplashScreen()),
      _route('/network-check', AppRouteNames.networkCheck, const NetworkCheckScreen()),

      GoRoute(
        path: '/welcome',
        name: AppRouteNames.welcome,
        pageBuilder: (context, state) => const NoTransitionPage(child: WelcomeScreen()),
      ),

      _route('/create-account', AppRouteNames.createAccount, const CreateAccountScreen()),
      _route('/sign-in', AppRouteNames.signIn, const SignInScreen()),
      _route('/forgot-password', AppRouteNames.forgotPassword, const ForgotPasswordRequestScreen()),
      _route('/password-reset-code', AppRouteNames.passwordResetCode, const PasswordResetCodeScreen()),
      _route('/create-new-password', AppRouteNames.createNewPassword, const CreateNewPasswordScreen()),
      _route('/phone-verification', AppRouteNames.phoneVerification, const PhoneVerificationScreen()),
      _route('/resend-limit', AppRouteNames.resendLimit, const ResendLimitScreen()),
      _route('/terms', AppRouteNames.terms, const TermsOfServiceScreen()),
      _route('/privacy', AppRouteNames.privacy, const PrivacyPolicyScreen()),
      _route('/community-guidelines', AppRouteNames.guidelines, const CommunityGuidelinesScreen()),
      _route('/maintenance', AppRouteNames.maintenance, const MaintenanceNoticeScreen()),
      _route('/app-update', AppRouteNames.appUpdate, const AppUpdateScreen()),
      _route('/blocked-region', AppRouteNames.blockedRegion, const BlockedRegionScreen()),
      _route('/suspended', AppRouteNames.suspended, const AccountSuspendedScreen()),
      _route('/terminated', AppRouteNames.terminated, const AccountTerminatedScreen()),

      // --- SECTION 7: AUTHENTICATED ENTRY ---
      GoRoute(
        path: '/home',
        redirect: (context, state) => '/auth-transition',
      ),

      GoRoute(
        path: '/auth-transition',
        name: AppRouteNames.authTransition,
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const AuthTransitionScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        ),
      ),

      _route('/purpose-selection', AppRouteNames.purposeSelection, const PurposeSelectionScreen()),
      _route('/buyer-home', AppRouteNames.buyerHome, const BuyerHomeScreen()),
      _route('/seller-home', AppRouteNames.sellerHome, const SellerHomeScreen()),
      _route('/learning-home', AppRouteNames.learningHome, const LearningHomeScreen()),
      _route('/support', AppRouteNames.support, const HelpSupportScreen()),

      // 🏛️ NEW ACCOUNT ROUTES
      _route('/profile', AppRouteNames.profile, const ProfileScreen()),
      _route('/notifications', AppRouteNames.notifications, const NotificationScreen()),
      _route('/settings', AppRouteNames.settings, const SettingsScreen()),
    ],
  );

  static GoRoute _route(String path, String name, Widget child) {
    return GoRoute(
      path: path,
      name: name,
      builder: (context, state) => child,
    );
  }
}