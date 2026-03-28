import 'package:flutter/material.dart';
import 'package:flurzi_market/features/auth/presentation/screens/legal_content_screen.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const LegalContentScreen(
      title: "Privacy Policy",
      content: """
Last Updated: March 2026

At Flurzi Market, your privacy is a core priority. This policy outlines how we collect, use, and protect your information across our Marketplace and Learning platforms.

1. INFORMATION WE COLLECT
• Profile Data: Name, email, and professional credentials provided during registration.
• Payment Data: Securely processed via third-party providers (we do not store full card numbers).
• Merchant Data: Tax IDs and bank details required for seller payouts.
• Usage Data: Insights into your course progress, search history, and purchase behavior to improve your experience.

2. HOW WE USE YOUR DATA
• To facilitate secure transactions between Buyers and Sellers.
• To personalize your Learning Dashboard and track educational milestones.
• To protect the platform against fraud, unauthorized access, and malicious code.
• To send essential system notifications and order updates.

3. DATA SHARING & THIRD PARTIES
We do not sell your personal data. We share information only with:
• Delivery partners (for physical product shipping).
• Payment gateways (for transaction processing).
• Instructors (only relevant student progress data for courses).

4. DATA SECURITY
We implement industry-standard encryption (SSL/TLS) and secure database protocols to protect your information. As a CTO-led platform, we prioritize high-performance security logic.

5. YOUR RIGHTS
You have the right to access, correct, or request the deletion of your personal data at any time through your Account Settings.

6. COOKIES & TRACKING
We use essential cookies to maintain your session and remember your mode preferences (Buyer/Seller/Learner).

7. UPDATES TO THIS POLICY
We may update this policy to reflect changes in our services or legal requirements. Continued use of the platform constitutes acceptance of the updated terms.

For privacy-related inquiries: privacy@flurzi.market
      """,
    );
  }
}