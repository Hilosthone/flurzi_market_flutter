import 'package:flutter/material.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';

class SellerSupportTab extends StatefulWidget {
  const SellerSupportTab({super.key});

  @override
  State<SellerSupportTab> createState() => _SellerSupportTabState();
}

class _SellerSupportTabState extends State<SellerSupportTab> {
  // 🏛️ FAQ Data Structure
  final List<Map<String, String>> _faqs = [
    {
      "q": "How long do payouts take?",
      "a": "Payouts are processed every Tuesday and Friday. Depending on your bank, it may take 1-3 business days to reflect in your account."
    },
    {
      "q": "Why was my product rejected?",
      "a": "Products are usually rejected due to low-quality images, missing descriptions, or violating our community guidelines. Check your email for specific feedback."
    },
    {
      "q": "How to increase my seller rating?",
      "a": "Maintain a fast response rate, ship orders within 24 hours, and ensure your product descriptions are 100% accurate to avoid disputes."
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // --- 1. SLIVER HEADER ---
          SliverAppBar(
            expandedHeight: 120,
            floating: false,
            pinned: true,
            backgroundColor: AppColors.background,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              title: const Text(
                "Seller Support",
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w900,
                  fontSize: 22,
                  letterSpacing: -1,
                ),
              ),
            ),
          ),

          // --- 2. QUICK CONTACT SECTION ---
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "How can we help you today?",
                    style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      _buildQuickAction(
                        icon: Icons.chat_bubble_outline_rounded,
                        label: "Live Chat",
                        color: AppColors.primary,
                        onTap: () {
                          // TODO: Integrate Intercom or Zendesk
                        },
                      ),
                      const SizedBox(width: 15),
                      _buildQuickAction(
                        icon: Icons.alternate_email_rounded,
                        label: "Email Us",
                        color: Colors.blueAccent,
                        onTap: () {
                          // TODO: Launch mailto: link
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // --- 3. HELP CATEGORIES ---
          SliverPadding(
            padding: const EdgeInsets.all(20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: 10),
                _buildSectionHeader("Help Categories"),
                const SizedBox(height: 12),
                _buildSupportCard(
                  title: "Payouts & Finance",
                  subtitle: "Tracking earnings and withdrawal issues",
                  icon: Icons.account_balance_wallet_outlined,
                ),
                _buildSupportCard(
                  title: "Product Listing",
                  subtitle: "Guidelines for high-quality uploads",
                  icon: Icons.inventory_2_outlined,
                ),
                _buildSupportCard(
                  title: "Order Disputes",
                  subtitle: "Managing returns and cancellations",
                  icon: Icons.gavel_outlined,
                ),
                _buildSupportCard(
                  title: "Account Security",
                  subtitle: "2FA, passwords, and verification",
                  icon: Icons.shield_outlined,
                ),
                const SizedBox(height: 30),

                // --- 4. FUNCTIONAL FAQS ---
                _buildSectionHeader("Frequent Questions"),
                const SizedBox(height: 12),
                ..._faqs.map((faq) => _buildFAQTile(faq['q']!, faq['a']!)).toList(),

                const SizedBox(height: 50),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAction({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 20),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: color.withOpacity(0.2)),
          ),
          child: Column(
            children: [
              Icon(icon, color: color, size: 28),
              const SizedBox(height: 8),
              Text(
                label,
                style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 14),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w800,
        color: AppColors.textPrimary,
      ),
    );
  }

  Widget _buildSupportCard({
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: AppColors.textPrimary, size: 22),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right_rounded, color: Colors.grey),
        ],
      ),
    );
  }

  // 🏛️ UPDATED: Functional FAQ Tile using ExpansionTile
  Widget _buildFAQTile(String question, String answer) {
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: AppColors.divider.withOpacity(0.05))),
        ),
        child: ExpansionTile(
          tilePadding: EdgeInsets.zero,
          iconColor: AppColors.primary,
          collapsedIconColor: Colors.grey,
          title: Text(
            question,
            style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary
            ),
          ),
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 16, top: 4),
              child: Text(
                answer,
                style: const TextStyle(
                    color: Colors.grey,
                    height: 1.5,
                    fontSize: 13,
                    fontWeight: FontWeight.w400
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}