import 'package:flutter/material.dart';
import 'package:flurzi_market/features/auth/presentation/screens/legal_content_screen.dart';

class TermsOfServiceScreen extends StatelessWidget {
  const TermsOfServiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const LegalContentScreen(
      title: "Terms of Service",
      content: """
Last Updated: March 2026

Welcome to Flurzi Market. By accessing or using our platform, you agree to be bound by these Terms of Service.

1. ACCEPTANCE OF TERMS
By creating an account as a Buyer, Seller, or Learner, you confirm your legal capacity to enter into this agreement and your compliance with all local laws in your jurisdiction.

2. USER ROLES & RESPONSIBILITIES
• Buyers: Agree to provide accurate payment information and acknowledge that digital products (courses/software) are subject to specific licensing.
• Sellers: Must provide authentic products/services. You are responsible for tax obligations arising from your sales.
• Learners: Access to educational content is personal and non-transferable.

3. INTELLECTUAL PROPERTY
All content, including the "Confident Tech" UI design, logos, and proprietary code, remains the exclusive property of Flurzi Market and its licensors. Users may not scrape, reverse-engineer, or redistribute platform assets without explicit written consent.

4. PAYMENTS & PAYOUTS
Payments are processed via secure third-party gateways. Sellers acknowledge that payouts are subject to verification periods and platform commission fees as detailed in the Merchant Dashboard.

5. PROHIBITED CONDUCT
You agree not to upload malicious code, engage in fraudulent transactions, or harass other members of the Flurzi community.

6. LIMITATION OF LIABILITY
Flurzi Market provides a venue for commerce and learning. We are not liable for direct or indirect damages resulting from third-party vendor interactions or data loss.

7. GOVERNING LAW
These terms are governed by the laws of the Federal Republic of Nigeria. Any disputes shall be resolved through arbitration in Kwara State.

Contact: legal@flurzi.market
      """,
    );
  }
}