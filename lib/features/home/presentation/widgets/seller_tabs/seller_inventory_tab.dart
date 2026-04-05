import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';

class SellerInventoryTab extends StatelessWidget {
  const SellerInventoryTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      // 🏛️ Professional FAB: Using Brand Primary instead of generic Green
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => HapticFeedback.lightImpact(),
        backgroundColor: AppColors.primary,
        elevation: 4,
        icon: const Icon(Icons.add_rounded, color: Colors.white, size: 20),
        label: const Text(
          "NEW PRODUCT",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, letterSpacing: 0.5, fontSize: 12),
        ),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 100), // Extra bottom padding for FAB
        children: [
          // --- 🏛️ INVENTORY KPI ROW ---
          Row(
            children: [
              _buildStatCard("Total SKU", "42", Icons.inventory_2_rounded, Colors.blueAccent),
              const SizedBox(width: 12),
              _buildStatCard("Low Stock", "03", Icons.auto_graph_rounded, Colors.orangeAccent),
            ],
          ),

          const SizedBox(height: 28),

          // --- 🏛️ SEARCH & FILTER BAR ---
          _buildSearchArea(),

          const SizedBox(height: 24),

          _buildSectionHeader("Live Listings", "42 Items"),
          const SizedBox(height: 16),

          // --- 🏛️ REFINED INVENTORY LIST ---
          _buildInventoryCard("Premium Leather Watch", "₦45,000", 12, Colors.green),
          _buildInventoryCard("Minimalist Work Desk", "₦120,000", 0, Colors.redAccent),
          _buildInventoryCard("Smart Hub Controller", "₦15,500", 5, Colors.orangeAccent),
          _buildInventoryCard("MERN Stack Mastery", "₦25,000", 850, Colors.blueAccent, isDigital: true),
        ],
      ),
    );
  }

  Widget _buildSearchArea() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      height: 52,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.textSecondary.withOpacity(0.08)),
      ),
      child: Row(
        children: [
          Icon(Icons.search_rounded, color: AppColors.textSecondary.withOpacity(0.5), size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search inventory...",
                hintStyle: TextStyle(color: AppColors.textSecondary.withOpacity(0.4), fontSize: 14),
                border: InputBorder.none,
              ),
            ),
          ),
          Icon(Icons.tune_rounded, color: AppColors.primary, size: 20),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.textSecondary.withOpacity(0.05)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
              child: Icon(icon, color: color, size: 18),
            ),
            const SizedBox(height: 16),
            Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, letterSpacing: -1)),
            Text(label, style: TextStyle(color: AppColors.textSecondary.withOpacity(0.7), fontSize: 11, fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, String count) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: AppColors.textPrimary)),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
          child: Text(count, style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w800, fontSize: 10)),
        ),
      ],
    );
  }

  Widget _buildInventoryCard(String name, String price, int stock, Color stockColor, {bool isDigital = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.textSecondary.withOpacity(0.04)),
      ),
      child: Row(
        children: [
          Stack(
            children: [
              Container(
                width: 64, height: 64,
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(14),
                ),
                // 🏛️ FIX: Changed Icons.Layers_rounded to Icons.layers_rounded
                child: Icon(isDigital ? Icons.layers_rounded : Icons.inventory_2_rounded, color: AppColors.textSecondary.withOpacity(0.3)),
              ),
              if (stock == 0)
                Positioned(
                  bottom: 0, right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                    child: const Icon(Icons.error_rounded, color: Colors.redAccent, size: 16),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14, color: AppColors.textPrimary)),
                const SizedBox(height: 4),
                Text(price, style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w900, fontSize: 13)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                stock == 0 ? "OUT OF STOCK" : "$stock IN STOCK",
                style: TextStyle(color: stockColor, fontSize: 9, fontWeight: FontWeight.w900, letterSpacing: 0.5),
              ),
              const SizedBox(height: 8),
              Icon(Icons.more_horiz_rounded, color: AppColors.textSecondary.withOpacity(0.4)),
            ],
          ),
        ],
      ),
    );
  }
}