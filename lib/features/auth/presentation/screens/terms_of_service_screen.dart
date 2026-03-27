import 'package:flutter/material.dart';
import 'package:flurzi_market/features/auth/presentation/screens/legal_content_screen.dart';

class TermsOfServiceScreen extends StatelessWidget {
  const TermsOfServiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const LegalContentScreen(
      title: "Terms of Service",
      content: "Insert your full terms of service text here...",
    );
  }
}