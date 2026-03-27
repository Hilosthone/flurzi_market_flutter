import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flurzi_market/core/theme/app_theme.dart';
import 'package:flurzi_market/routes/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Set status bar to transparent for a premium look
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(statusBarColor: Colors.transparent),
  );

  // Lock orientation to portrait for a consistent marketplace experience
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  runApp(const FlurziApp());
}

class FlurziApp extends StatelessWidget {
  const FlurziApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Flurzi Market',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme, // Premium Dark Theme
      routerConfig: AppRouter.router,
    );
  }
}