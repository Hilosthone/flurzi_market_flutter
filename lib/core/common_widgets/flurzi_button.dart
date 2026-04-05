import 'package:flutter/material.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';

class FlurziButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed; // 🏛️ CTO Tip: Make nullable to handle disabled states
  final bool isSecondary;
  final IconData? icon;
  final bool isLoading;

  const FlurziButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isSecondary = false,
    this.icon,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    // 🏛️ Dynamic Color Engine: Ensures visibility on any background
    final Color contentColor = isSecondary ? AppColors.primary : Colors.white;
    final Color loaderColor = isSecondary ? AppColors.primary : Colors.white;

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 200),
      opacity: onPressed == null || isLoading ? 0.6 : 1.0,
      child: Container(
        width: double.infinity,
        height: 56,
        decoration: isSecondary
            ? BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          // Premium Outlined Style with subtle tint
          color: AppColors.primary.withOpacity(0.04),
          border: Border.all(
              color: AppColors.primary.withOpacity(0.2),
              width: 1.5
          ),
        )
            : BoxDecoration(
          // 🏛️ New Royal Blue Gradient (Deep to Vibrant)
          gradient: const LinearGradient(
            colors: [AppColors.primary, Color(0xFF3F51B5)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.25),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: isLoading ? null : onPressed,
            borderRadius: BorderRadius.circular(16),
            splashColor: contentColor.withOpacity(0.1),
            highlightColor: contentColor.withOpacity(0.05),
            child: Center(
              child: isLoading
                  ? SizedBox(
                height: 22,
                width: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: loaderColor,
                ),
              )
                  : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: 20, color: contentColor),
                    const SizedBox(width: 12),
                  ],
                  Text(
                    text,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800, // 🏛️ Thicker font for premium feel
                      color: contentColor, // ✅ FIXED: Now uses dynamic color
                      letterSpacing: -0.2,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}