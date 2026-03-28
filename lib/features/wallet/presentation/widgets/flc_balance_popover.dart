import 'package:flutter/material.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';

class FlcBalancePopover extends StatelessWidget {
  final double balance;
  const FlcBalancePopover({super.key, required this.balance});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface.withOpacity(0.95),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.primary.withOpacity(0.2)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20)],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text("FLURZI COIN BALANCE", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
          const SizedBox(height: 12),
          Text(
            "${balance.toStringAsFixed(2)} FLC",
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: AppColors.primary),
          ),
          const Divider(height: 32),
          _actionRow(Icons.add_circle_outline, "Top Up Wallet", () {}),
          _actionRow(Icons.history_rounded, "Transaction History", () {}),
        ],
      ),
    );
  }

  Widget _actionRow(IconData icon, String label, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, size: 20, color: AppColors.textSecondary),
      title: Text(label, style: const TextStyle(fontSize: 14)),
      onTap: onTap,
      contentPadding: EdgeInsets.zero,
      visualDensity: VisualDensity.compact,
    );
  }
}