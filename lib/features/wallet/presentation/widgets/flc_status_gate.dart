import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flurzi_market/features/wallet/providers/wallet_provider.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';

class FlcStatusGate extends ConsumerWidget {
  final Widget child;
  const FlcStatusGate({super.key, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wallet = ref.watch(walletProvider);

    return Stack(
      children: [
        child, // The main app content

        // 🛑 10. Zero Balance Read-Only Lock Screen
        if (wallet.isZero)
          _buildLockOverlay(context),

        // ⚠️ 8 & 9. Balance Warnings (Toast style)
        if (wallet.isLow || wallet.isCritical)
          Positioned(
            top: 100,
            left: 20,
            right: 20,
            child: _buildWarningBanner(wallet),
          ),
      ],
    );
  }

  Widget _buildLockOverlay(BuildContext context) {
    return Container(
      color: Colors.black.withOpacity(0.85),
      padding: const EdgeInsets.all(40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.lock_clock_rounded, size: 80, color: Colors.amber),
          const SizedBox(height: 24),
          const Text(
            "MARKETPLACE LOCKED",
            style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 12),
          const Text(
            "Your FLC balance is zero. Please top up to resume trading or interacting with the marketplace.",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () {}, // 11. Navigate to Purchase FLC
            style: ElevatedButton.styleFrom(backgroundColor: Colors.amber, foregroundColor: Colors.black),
            child: const Text("PURCHASE FLC NOW"),
          ),
        ],
      ),
    );
  }

  Widget _buildWarningBanner(WalletState wallet) {
    final isCritical = wallet.isCritical;
    return Material(
      elevation: 8,
      borderRadius: BorderRadius.circular(12),
      color: isCritical ? Colors.red : Colors.orange,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        child: Row(
          children: [
            Icon(isCritical ? Icons.report_problem : Icons.warning_amber, color: Colors.white),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                isCritical ? "CRITICAL BALANCE: ${wallet.balance} FLC" : "LOW BALANCE: ${wallet.balance} FLC",
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}