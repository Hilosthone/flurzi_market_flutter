import 'package:flutter/material.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';

class FlcBalancePill extends StatelessWidget {
  final double balance;
  final VoidCallback? onTap;

  const FlcBalancePill({
    super.key,
    required this.balance,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // 🏛️ Economy Health Logic
    Color stateColor;
    if (balance <= 0) {
      stateColor = AppColors.flcLocked;
    } else if (balance < 10) {
      stateColor = AppColors.flcCritical;
    } else if (balance < 50) {
      stateColor = AppColors.flcLow;
    } else {
      stateColor = AppColors.primary;
    }

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: stateColor.withOpacity(0.08),
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: stateColor.withOpacity(0.3), width: 1.2),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.account_balance_wallet_rounded, size: 14, color: stateColor),
            const SizedBox(width: 6),
            Text(
              "${balance.toStringAsFixed(0)} FLC",
              style: TextStyle(
                color: stateColor,
                fontWeight: FontWeight.w900,
                fontSize: 13,
                letterSpacing: 0.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}