import 'package:flutter/material.dart';
import 'package:flurzi_market/features/auth/presentation/screens/legal_content_screen.dart';

class CommunityGuidelinesScreen extends StatelessWidget {
  const CommunityGuidelinesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const LegalContentScreen(
      title: "Community Guidelines",
      content: """
Last Updated: March 2026

Flurzi Market is a high-performance ecosystem for elite buyers, sellers, and learners. To maintain a professional and secure environment, all members must adhere to these standards.

1. PROFESSIONALISM & INTEGRITY
• Accuracy: Sellers must provide precise technical specifications and honest descriptions of products and services.
• Originality: We have a zero-tolerance policy for plagiarism. All courses, software, and creative assets must be the original work of the provider or properly licensed.

2. RESPECTFUL INTERACTION
• Communication: Use professional language in reviews, support tickets, and community forums. Harassment, hate speech, and toxicity are strictly prohibited.
• Feedback: Constructive criticism is encouraged; however, defamatory or malicious reviews intended to sabotage competitors will be removed.

3. LEARNING DISCIPLINE
• Academic Honesty: For our Learning Mode, students are expected to complete quizzes and assignments independently. Sharing answers or bypassing time-restricted content undermines the learning logic.
• Support Etiquette: When requesting technical assistance from mentors, provide clear, detailed documentation of the issue.

4. SAFETY & SECURITY
• Data Protection: Never request or share sensitive personal information, such as passwords or private financial details, within the community spaces.
• Platform Integrity: Do not attempt to bypass platform security, use bots for automated purchases, or exploit system vulnerabilities.

5. ENFORCEMENT
Violations of these guidelines may result in:
• Content removal or deactivation.
• Temporary suspension of buying or selling privileges.
• Permanent account termination for severe or repeated offenses.

We are committed to fostering a space where innovation and commerce thrive. Thank you for helping us maintain the Flurzi standard.

Inquiries: community@flurzi.market
      """,
    );
  }
}