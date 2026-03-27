import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// Feature: Auth & System (Section 6)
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

// Feature: Home & Entry (Section 7)
import 'package:flurzi_market/features/home/presentation/screens/auth_transition_screen.dart';
import 'package:flurzi_market/features/home/presentation/screens/purpose_selection_screen.dart';
import 'package:flurzi_market/features/home/presentation/screens/buyer_home_screen.dart';
import 'package:flurzi_market/features/home/presentation/screens/seller_home_screen.dart';
import 'package:flurzi_market/features/home/presentation/screens/learning_home_screen.dart';
import 'package:flurzi_market/features/home/presentation/screens/help_support_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/splash',
    debugLogDiagnostics: true, // Useful for catching route issues in the console
    routes: [
      // --- SECTION 6: SYSTEM & AUTH ---
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/network-check',
        builder: (context, state) => const NetworkCheckScreen(),
      ),
      GoRoute(
        path: '/welcome',
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: '/create-account',
        builder: (context, state) => const CreateAccountScreen(),
      ),
      GoRoute(
        path: '/sign-in',
        builder: (context, state) => const SignInScreen(),
      ),
      GoRoute(
        path: '/forgot-password',
        builder: (context, state) => const ForgotPasswordRequestScreen(),
      ),
      GoRoute(
        path: '/password-reset-code',
        builder: (context, state) => const PasswordResetCodeScreen(),
      ),
      GoRoute(
        path: '/create-new-password',
        builder: (context, state) => const CreateNewPasswordScreen(),
      ),
      GoRoute(
        path: '/phone-verification',
        builder: (context, state) => const PhoneVerificationScreen(),
      ),
      GoRoute(
        path: '/resend-limit',
        builder: (context, state) => const ResendLimitScreen(),
      ),
      GoRoute(
        path: '/terms',
        builder: (context, state) => const TermsOfServiceScreen(),
      ),
      GoRoute(
        path: '/privacy',
        builder: (context, state) => const PrivacyPolicyScreen(),
      ),
      GoRoute(
        path: '/guidelines',
        builder: (context, state) => const CommunityGuidelinesScreen(),
      ),
      GoRoute(
        path: '/maintenance',
        builder: (context, state) => const MaintenanceNoticeScreen(),
      ),
      GoRoute(
        path: '/app-update',
        builder: (context, state) => const AppUpdateScreen(),
      ),
      GoRoute(
        path: '/blocked-region',
        builder: (context, state) => const BlockedRegionScreen(),
      ),
      GoRoute(
        path: '/suspended',
        builder: (context, state) => const AccountSuspendedScreen(),
      ),
      GoRoute(
        path: '/terminated',
        builder: (context, state) => const AccountTerminatedScreen(),
      ),

      // --- SECTION 7: AUTHENTICATED ENTRY & GLOBAL NAV ---

      // 7.1: Base Home Redirect
      // This catches any stray '/home' calls and funnels them through the transition logic
      GoRoute(
        path: '/home',
        redirect: (context, state) => '/auth-transition',
      ),

      // 7.2: Greeting & Redirect logic
      GoRoute(
        path: '/auth-transition',
        builder: (context, state) => const AuthTransitionScreen(),
      ),

      // 7.3: Path choosing
      GoRoute(
        path: '/purpose-selection',
        builder: (context, state) => const PurposeSelectionScreen(),
      ),

      // 7.4: Buyer Mode
      GoRoute(
        path: '/buyer-home',
        builder: (context, state) => const BuyerHomeScreen(),
      ),

      // 7.5: Seller Mode
      GoRoute(
        path: '/seller-home',
        builder: (context, state) => const SellerHomeScreen(),
      ),

      // 7.6: Learning Mode
      GoRoute(
        path: '/learning-home',
        builder: (context, state) => const LearningHomeScreen(),
      ),

      // 7.15: Help & Support Center
      GoRoute(
        path: '/support',
        builder: (context, state) => const HelpSupportScreen(),
      ),
    ],
  );
}