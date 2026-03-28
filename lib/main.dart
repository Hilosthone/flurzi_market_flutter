// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flurzi_market/core/theme/app_theme.dart';
// import 'package:flurzi_market/routes/app_router.dart';
//
// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//
//   // Set status bar to transparent for a premium look
//   SystemChrome.setSystemUIOverlayStyle(
//     const SystemUiOverlayStyle(statusBarColor: Colors.transparent),
//   );
//
//   // Lock orientation to portrait for a consistent marketplace experience
//   await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
//
//   runApp(const FlurziApp());
// }
//
// class FlurziApp extends StatelessWidget {
//   const FlurziApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp.router(
//       title: 'Flurzi Market',
//       debugShowCheckedModeBanner: false,
//       theme: AppTheme.darkTheme, // Premium Dark Theme
//       routerConfig: AppRouter.router,
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// --- CORE ENGINE IMPORTS ---
import 'package:flurzi_market/core/theme/app_theme.dart';
import 'package:flurzi_market/routes/app_router.dart';

// --- GLOBAL SYSTEMS ---
import 'package:flurzi_market/features/wallet/presentation/widgets/flc_status_gate.dart';

void main() async {
  // 1. Ensure Flutter framework and engine are fully operational
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Premium System UI Configuration
  // Ensures the status bar and navigation bar align with the dark tech aesthetic
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: Colors.black,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );

  // 3. Strict Device Discipline
  // Lock orientation to portrait to maintain UI integrity across all 30+ screens
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // 4. THE ROOT ENGINE: ProviderScope
  // Essential: Wrapping here ensures every widget in the tree can access Riverpod providers
  runApp(
    const ProviderScope(
      child: FlurziApp(),
    ),
  );
}

class FlurziApp extends StatelessWidget {
  const FlurziApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Flurzi Market',
      debugShowCheckedModeBanner: false,

      // 🏛️ The Global Theme Engine (Premium Dark)
      theme: AppTheme.darkTheme,

      // 🏛️ The Centralized Route Engine (GoRouter)
      routerConfig: AppRouter.router,

      // 🏛️ The Global Overlay Manager (FLC Balance & Status)
      // The builder wraps every page transition with the FlcStatusGate logic.
      builder: (context, child) {
        return FlcStatusGate(
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}