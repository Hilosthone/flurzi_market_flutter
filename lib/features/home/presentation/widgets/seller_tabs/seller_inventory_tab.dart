import 'package:flutter/material.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';

class SellerInventoryTab extends StatelessWidget {
  const SellerInventoryTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: Colors.green.shade700,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text("Add Product", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              _statCard("Total Items", "24", Icons.inventory_2_outlined),
              const SizedBox(width: 12),
              _statCard("Out of Stock", "3", Icons.warning_amber_rounded, isWarning: true),
            ],
          ),
          const SizedBox(height: 24),
          const Text("Live Listings", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          _inventoryItem("Premium Leather Watch", "₦45,000", "12 in stock", Colors.green),
          _inventoryItem("Minimalist Work Desk", "₦120,000", "0 in stock", Colors.red),
          _inventoryItem("Smart Hub Controller", "₦15,500", "5 in stock", Colors.orange),
        ],
      ),
    );
  }

  Widget _statCard(String label, String value, IconData icon, {bool isWarning = false}) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: isWarning ? Colors.red : Colors.green, size: 20),
            const SizedBox(height: 12),
            Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
            Text(label, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _inventoryItem(String name, String price, String stock, Color stockColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Container(
          width: 50, height: 50,
          decoration: BoxDecoration(color: AppColors.background, borderRadius: BorderRadius.circular(8)),
          child: const Icon(Icons.image_outlined, color: AppColors.textSecondary),
        ),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        subtitle: Text(price, style: TextStyle(color: Colors.green.shade700, fontWeight: FontWeight.bold)),
        trailing: Text(stock, style: TextStyle(color: stockColor, fontSize: 12, fontWeight: FontWeight.bold)),
      ),
    );
  }
}