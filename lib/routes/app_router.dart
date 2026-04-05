import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// --- FEATURE: AUTH & SYSTEM ---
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

// --- FEATURE: HOME & ENTRY ---
import 'package:flurzi_market/features/home/presentation/screens/auth_transition_screen.dart';
import 'package:flurzi_market/features/home/presentation/screens/purpose_selection_screen.dart';
import 'package:flurzi_market/features/home/presentation/screens/buyer_home_screen.dart';
import 'package:flurzi_market/features/home/presentation/screens/seller_home_screen.dart';
import 'package:flurzi_market/features/home/presentation/screens/learning_home_screen.dart';
import 'package:flurzi_market/features/home/presentation/screens/help_support_screen.dart';

// --- FEATURE: PROFILE & SETTINGS ---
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
  static const String accountSuspended = 'account_suspended';
  static const String accountTerminated = 'account_terminated';

  static const String authTransition = 'auth_transition';
  static const String purposeSelection = 'purpose_selection';
  static const String buyerHome = 'buyer_home';
  static const String sellerHome = 'seller_home';
  static const String learningHome = 'learning_home';
  static const String support = 'support';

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
            Text("Terminal Path Error: ${state.uri.path}",
                style: const TextStyle(fontWeight: FontWeight.w900, letterSpacing: -0.5)),
            const SizedBox(height: 24),
            TextButton(
              onPressed: () => context.goNamed(AppRouteNames.welcome),
              child: const Text("REBOOT TO WELCOME",
                  style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1.2)),
            ),
          ],
        ),
      ),
    ),

    routes: [
      // 🏛️ STARTUP: Fast fade-in for brand presence
      _route('/splash', AppRouteNames.splash, const SplashScreen()),

      _route('/network-check', AppRouteNames.networkCheck, const NetworkCheckScreen()),

      // 🏛️ WELCOME: Hero-friendly NoTransition to prevent logo jitter
      GoRoute(
        path: '/welcome',
        name: AppRouteNames.welcome,
        pageBuilder: (context, state) => const NoTransitionPage(child: WelcomeScreen()),
      ),

      // --- AUTHENTICATION FLOW ---
      _route('/create-account', AppRouteNames.createAccount, const CreateAccountScreen()),
      _route('/sign-in', AppRouteNames.signIn, const SignInScreen()),
      _route('/forgot-password', AppRouteNames.forgotPassword, const ForgotPasswordRequestScreen()),
      _route('/password-reset-code', AppRouteNames.passwordResetCode, const PasswordResetCodeScreen()),
      _route('/create-new-password', AppRouteNames.createNewPassword, const CreateNewPasswordScreen()),
      _route('/phone-verification', AppRouteNames.phoneVerification, const PhoneVerificationScreen()),
      _route('/resend-limit', AppRouteNames.resendLimit, const ResendLimitScreen()),

      // --- SYSTEM & COMPLIANCE ---
      _route('/terms', AppRouteNames.terms, const TermsOfServiceScreen()),
      _route('/privacy', AppRouteNames.privacy, const PrivacyPolicyScreen()),
      _route('/community-guidelines', AppRouteNames.guidelines, const CommunityGuidelinesScreen()),
      _route('/maintenance', AppRouteNames.maintenance, const MaintenanceNoticeScreen()),
      _route('/app-update', AppRouteNames.appUpdate, const AppUpdateScreen()),
      _route('/blocked-region', AppRouteNames.blockedRegion, const BlockedRegionScreen()),
      _route('/suspended', AppRouteNames.accountSuspended, const AccountSuspendedScreen()),
      _route('/terminated', AppRouteNames.accountTerminated, const AccountTerminatedScreen()),

      // --- CORE ECOSYSTEM ---
      GoRoute(
        path: '/home',
        redirect: (context, state) => '/auth-transition',
      ),

      _route('/auth-transition', AppRouteNames.authTransition, const AuthTransitionScreen()),
      _route('/purpose-selection', AppRouteNames.purposeSelection, const PurposeSelectionScreen()),
      _route('/buyer-home', AppRouteNames.buyerHome, const BuyerHomeScreen()),
      _route('/seller-home', AppRouteNames.sellerHome, const SellerHomeScreen()),
      _route('/learning-home', AppRouteNames.learningHome, const LearningHomeScreen()),
      _route('/support', AppRouteNames.support, const HelpSupportScreen()),

      // --- USER ACCOUNT ---
      _route('/profile', AppRouteNames.profile, const ProfileScreen()),
      _route('/notifications', AppRouteNames.notifications, const NotificationScreen()),
      _route('/settings', AppRouteNames.settings, const SettingsScreen()),
    ],
  );

  /// 🏛️ HELPER: The "2026 Drift" Transition
  /// Provides a high-fidelity vertical drift and fade.
  static GoRoute _route(String path, String name, Widget child) {
    return GoRoute(
      path: path,
      name: name,
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: child,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          // Subtle lift effect (5% of screen height)
          final tween = Tween<Offset>(
            begin: const Offset(0.0, 0.05),
            end: Offset.zero,
          ).chain(CurveTween(curve: Curves.easeOutQuart));

          return FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: animation.drive(tween),
              child: child,
            ),
          );
        },
      ),
    );
  }
}