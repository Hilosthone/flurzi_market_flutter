import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';
import 'package:flurzi_market/routes/app_router.dart';

// 🏛️ Premium Components
import 'package:flurzi_market/core/common_widgets/loading_overlay.dart';

class PurposeSelectionScreen extends StatefulWidget {
  const PurposeSelectionScreen({super.key});

  @override
  State<PurposeSelectionScreen> createState() => _PurposeSelectionScreenState();
}

class _PurposeSelectionScreenState extends State<PurposeSelectionScreen> {
  bool _isLoading = false;
  String _loadingMessage = "CONFIGURING_WORKSPACE";

  // 🏛️ Secure Handshake for Workspace Selection
  Future<void> _handleSelection(String routeName, String message) async {
    setState(() {
      _isLoading = true;
      _loadingMessage = message.toUpperCase();
    });

    HapticFeedback.mediumImpact();

    // Simulate workspace provisioning
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() => _isLoading = false);
      HapticFeedback.lightImpact();
      context.goNamed(routeName);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 28.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 60),

                  // --- 🏛️ PREMIUM HEADER ---
                  const Text(
                    "Define Your journey",
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.w900,
                      color: AppColors.primary,
                      letterSpacing: -1.8,
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "Select your primary workspace for today. You can toggle between these modes instantly from your dashboard.",
                    style: TextStyle(
                      fontSize: 15,
                      color: AppColors.textSecondary.withOpacity(0.7),
                      height: 1.6,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  const SizedBox(height: 48),

                  // --- 🏛️ PATH SELECTIONS ---
                  _buildPurposeCard(
                    context,
                    title: "Premium Buyer",
                    subtitle: "Access the global marketplace, exclusive deals, and elite services.",
                    icon: Icons.shopping_cart_checkout_rounded,
                    accentColor: AppColors.primary,
                    onTap: () => _handleSelection(AppRouteNames.buyerHome, "Syncing_Marketplace"),
                  ),

                  const SizedBox(height: 20),

                  _buildPurposeCard(
                    context,
                    title: "Verified Merchant",
                    subtitle: "Scale your enterprise, manage inventory, and track global revenue.",
                    icon: Icons.account_balance_wallet_rounded,
                    accentColor: Colors.greenAccent.shade700,
                    onTap: () => _handleSelection(AppRouteNames.sellerHome, "Initializing_Merchant_Hub"),
                  ),

                  const SizedBox(height: 20),

                  _buildPurposeCard(
                    context,
                    title: "Knowledge Seeker",
                    subtitle: "Master new skills with professional courses and accredited certificates.",
                    icon: Icons.auto_stories_rounded,
                    accentColor: Colors.orangeAccent.shade700,
                    onTap: () => _handleSelection(AppRouteNames.learningHome, "Loading_Knowledge_Base"),
                  ),

                  const SizedBox(height: 40),

                  // --- 🏛️ FOOTER NOTE ---
                  Center(
                    child: Text(
                      "SECURE ECOSYSTEM • ENCRYPTED DATA",
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                        color: AppColors.textSecondary.withOpacity(0.3),
                        letterSpacing: 2.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),

        // 🏛️ 2026 OVERLAY SYSTEM: Dynamic messaging based on selection
        if (_isLoading)
          FlurziOverlay(message: _loadingMessage),
      ],
    );
  }

  Widget _buildPurposeCard(
      BuildContext context, {
        required String title,
        required String subtitle,
        required IconData icon,
        required Color accentColor,
        required VoidCallback onTap,
      }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: accentColor.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(24),
          splashColor: accentColor.withOpacity(0.05),
          highlightColor: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.divider.withOpacity(0.5), width: 1),
            ),
            child: Row(
              children: [
                Container(
                  height: 64,
                  width: 64,
                  decoration: BoxDecoration(
                    color: accentColor.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Icon(icon, color: accentColor, size: 30),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          color: AppColors.textPrimary,
                          letterSpacing: -0.5,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.textSecondary.withOpacity(0.8),
                          height: 1.4,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 14,
                  color: AppColors.textSecondary.withOpacity(0.3),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}