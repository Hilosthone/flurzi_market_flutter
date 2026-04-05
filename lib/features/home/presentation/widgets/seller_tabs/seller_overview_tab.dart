import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';

class SellerOverviewTab extends StatelessWidget {
  const SellerOverviewTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 30),
        children: [
          // --- 🏛️ PREMIUM REVENUE BOARD ---
          _buildRevenueBoard(context),

          const SizedBox(height: 28),

          // --- 🏛️ STRATEGIC INSIGHTS GRID ---
          _buildSectionHeader("Business Insights", "View Analytics"),
          const SizedBox(height: 14),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            mainAxisSpacing: 14,
            crossAxisSpacing: 14,
            childAspectRatio: 1.4, // Professional balanced ratio
            children: [
              _buildActionCard(Icons.analytics_rounded, "Gross Sales", "+18.4%", Colors.blueAccent),
              _buildActionCard(Icons.inventory_2_rounded, "Inventory", "24 SKUs", Colors.orangeAccent),
              _buildActionCard(Icons.token_rounded, "Store Credit", "₦12,400", Colors.purpleAccent),
              _buildActionCard(Icons.campaign_rounded, "Ad Reach", "4.2k", Colors.teal),
            ],
          ),

          const SizedBox(height: 32),

          // --- 🏛️ RECENT ACTIVITY FEED ---
          _buildSectionHeader("Real-time Activity", "History"),
          const SizedBox(height: 14),
          _buildActivityTile("Next.js Enterprise Template", "₦85,000", "Settled", "4m ago", true),
          _buildActivityTile("Logitech MX Master 3S", "₦142,000", "Processing", "2h ago", false),
          _buildActivityTile("Cloud Infrastructure Setup", "₦210,000", "Settled", "Yesterday", true),
          _buildActivityTile("React Native UI Kit", "₦25,000", "Failed", "2 days ago", null),
        ],
      ),
    );
  }

  Widget _buildRevenueBoard(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: LinearGradient(
          colors: [AppColors.primary, AppColors.primary.withOpacity(0.85)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Stack(
          children: [
            // 🏛️ Subtle Background Decorative Elements
            Positioned(
              right: -30,
              top: -30,
              child: CircleAvatar(radius: 80, backgroundColor: Colors.white.withOpacity(0.05)),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "AVAILABLE BALANCE",
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.6),
                          fontSize: 11,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.2,
                        ),
                      ),
                      Icon(Icons.verified_user_rounded, color: Colors.white.withOpacity(0.4), size: 18),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "₦2,480,000.00",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -1,
                    ),
                  ),
                  const SizedBox(height: 24),
                  // 🏛️ Glassmorphic Stat Bar
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white.withOpacity(0.1)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildStatItem("Orders", "214", Icons.shopping_cart_outlined),
                        _buildStatItem("Growth", "+12%", Icons.trending_up_rounded),
                        _buildStatItem("Payouts", "₦450k", Icons.account_balance_rounded),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.white.withOpacity(0.6), size: 14),
        const SizedBox(height: 6),
        Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 15)),
        Text(label, style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 9, fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _buildSectionHeader(String title, String action) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: AppColors.textPrimary, letterSpacing: -0.5),
        ),
        TextButton(
          onPressed: () {},
          style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: const Size(50, 30)),
          child: Text(
            action,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: AppColors.primary),
          ),
        ),
      ],
    );
  }

  Widget _buildActionCard(IconData icon, String title, String data, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.textSecondary.withOpacity(0.06), width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: color, size: 20),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(color: AppColors.textSecondary.withOpacity(0.8), fontSize: 11, fontWeight: FontWeight.w700)),
              const SizedBox(height: 2),
              Text(data, style: const TextStyle(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.w900)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActivityTile(String title, String price, String status, String time, bool? isSuccess) {
    final Color statusColor = isSuccess == null ? Colors.redAccent : (isSuccess ? Colors.green : Colors.orange);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.textSecondary.withOpacity(0.04)),
      ),
      child: Row(
        children: [
          // 🏛️ Dynamic Status Indicator
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              isSuccess == null ? Icons.close_rounded : (isSuccess ? Icons.check_rounded : Icons.more_horiz_rounded),
              color: statusColor,
              size: 20,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13.5)),
                const SizedBox(height: 2),
                Text(time, style: TextStyle(color: AppColors.textSecondary.withOpacity(0.6), fontSize: 11, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(price, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 14)),
              const SizedBox(height: 2),
              Text(status.toUpperCase(), style: TextStyle(color: statusColor, fontSize: 9, fontWeight: FontWeight.w900, letterSpacing: 0.5)),
            ],
          ),
        ],
      ),
    );
  }
}