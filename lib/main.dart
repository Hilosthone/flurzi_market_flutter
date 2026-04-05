import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// --- CORE ENGINE IMPORTS ---
import 'package:flurzi_market/core/theme/app_theme.dart';
import 'package:flurzi_market/routes/app_router.dart';

// --- GLOBAL SYSTEMS ---
import 'package:flurzi_market/features/wallet/presentation/widgets/flc_status_gate.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 🏛️ Refactored for Professional White Aesthetic
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark, // ✅ Icons are now dark (visible)
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);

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

      // 🏛️ Resolved: Mapping to the new lightTheme getter
      theme: AppTheme.lightTheme,

      routerConfig: AppRouter.router,

      builder: (context, child) {
        // Keeps the FLC Status Gate active globally
        return FlcStatusGate(
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}