// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:flurzi_market/core/constants/app_colors.dart';
// import 'package:flurzi_market/routes/app_router.dart';
//
// // --- Clean external widget imports ---
// import 'package:flurzi_market/features/wallet/presentation/widgets/flc_balance_pill.dart';
// import 'package:flurzi_market/features/wallet/presentation/widgets/flc_balance_popover.dart';
//
// // --- FEATURE TAB IMPORTS ---
// import 'package:flurzi_market/features/home/presentation/widgets/seller_tabs/seller_overview_tab.dart';
// import 'package:flurzi_market/features/home/presentation/widgets/seller_tabs/seller_inventory_tab.dart';
// import 'package:flurzi_market/features/home/presentation/widgets/seller_tabs/seller_earnings_tab.dart';
// import 'package:flurzi_market/features/home/presentation/widgets/seller_tabs/seller_shop_tab.dart';
// import 'package:flurzi_market/features/home/presentation/widgets/seller_tabs/seller_support_tab.dart';
//
// class SellerHomeScreen extends StatefulWidget {
//   const SellerHomeScreen({super.key});
//
//   @override
//   State<SellerHomeScreen> createState() => _SellerHomeScreenState();
// }
//
// class _SellerHomeScreenState extends State<SellerHomeScreen> {
//   int _selectedIndex = 0;
//
//   // 🏛️ Optimized pages list
//   final List<Widget> _pages = [
//     const SellerOverviewTab(),
//     const SellerInventoryTab(),
//     const SellerEarningsTab(),
//     const SellerSupportTab(),
//     const SellerShopTab(),
//   ];
//
//   final List<String> _titles = [
//     "Seller Dashboard",
//     "Inventory & Stock",
//     "Earnings Insight",
//     "Concierge Support",
//     "Store Intelligence",
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     // 🏛️ 2026 Seller Identity: A sharp, deep Forest Green
//     const Color sellerPrimary = Color(0xFF1B5E20);
//
//     return Scaffold(
//       backgroundColor: AppColors.background,
//
//       appBar: AppBar(
//         backgroundColor: AppColors.background,
//         elevation: 0,
//         scrolledUnderElevation: 0,
//         leadingWidth: 72,
//         leading: UnconstrainedBox(
//           child: AnimatedContainer(
//             duration: const Duration(milliseconds: 400),
//             padding: const EdgeInsets.all(2),
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               border: Border.all(
//                 color: sellerPrimary.withOpacity(_selectedIndex == 4 ? 1.0 : 0.1),
//                 width: 1.5,
//               ),
//             ),
//             child: CircleAvatar(
//               radius: 17,
//               backgroundColor: sellerPrimary.withOpacity(0.05),
//               child: const Icon(Icons.storefront_rounded, size: 18, color: sellerPrimary),
//             ),
//           ),
//         ),
//         title: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             AnimatedSwitcher(
//               duration: const Duration(milliseconds: 300),
//               child: Text(
//                 _titles[_selectedIndex],
//                 key: ValueKey(_titles[_selectedIndex]),
//                 style: const TextStyle(
//                   color: AppColors.textPrimary,
//                   fontWeight: FontWeight.w900,
//                   fontSize: 18,
//                   letterSpacing: -0.8,
//                 ),
//               ),
//             ),
//             const Text(
//               "Elite Merchant Access", // 🏛️ 2026 branding
//               style: TextStyle(
//                 color: Colors.grey,
//                 fontSize: 10,
//                 fontWeight: FontWeight.w700,
//                 letterSpacing: 0.5,
//               ),
//             ),
//           ],
//         ),
//         centerTitle: false,
//         actions: [
//           FlcBalancePill(
//             balance: 1250,
//             onTap: () => _showBalance(context),
//           ),
//           const SizedBox(width: 4),
//           _buildNotificationAction(),
//           const SizedBox(width: 8),
//         ],
//       ),
//
//       // 🏛️ BODY: Premium "Drift" Transition
//       body: AnimatedSwitcher(
//         duration: const Duration(milliseconds: 450),
//         switchInCurve: Curves.easeOutQuart,
//         switchOutCurve: Curves.easeInQuart,
//         transitionBuilder: (child, animation) {
//           return FadeTransition(
//             opacity: animation,
//             child: SlideTransition(
//               position: Tween<Offset>(
//                 begin: const Offset(0.0, 0.01),
//                 end: Offset.zero,
//               ).animate(animation),
//               child: child,
//             ),
//           );
//         },
//         child: _pages[_selectedIndex],
//       ),
//
//       bottomNavigationBar: Container(
//         decoration: BoxDecoration(
//           color: AppColors.background,
//           border: Border(
//             top: BorderSide(color: AppColors.divider.withOpacity(0.04), width: 1),
//           ),
//         ),
//         child: BottomNavigationBar(
//           currentIndex: _selectedIndex,
//           onTap: (index) => setState(() => _selectedIndex = index),
//           type: BottomNavigationBarType.fixed,
//           backgroundColor: AppColors.background,
//           selectedItemColor: sellerPrimary,
//           unselectedItemColor: AppColors.textSecondary.withOpacity(0.4),
//           selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w900, fontSize: 10),
//           unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 10),
//           elevation: 0,
//           items: [
//             _buildNavItem(Icons.analytics_outlined, Icons.analytics_rounded, "Overview"),
//             _buildNavItem(Icons.inventory_2_outlined, Icons.inventory_2_rounded, "Inventory"),
//             _buildNavItem(Icons.account_balance_outlined, Icons.account_balance_rounded, "Payouts"),
//             _buildNavItem(Icons.chat_bubble_outline_rounded, Icons.chat_bubble_rounded, "Support"),
//             _buildNavItem(Icons.settings_outlined, Icons.settings_rounded, "Store"),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // 🏛️ HELPER: Consistent Premium Nav Items
//   BottomNavigationBarItem _buildNavItem(IconData icon, IconData active, String label) {
//     return BottomNavigationBarItem(
//       icon: Padding(
//         padding: const EdgeInsets.symmetric(vertical: 5),
//         child: Icon(icon, size: 22),
//       ),
//       activeIcon: Padding(
//         padding: const EdgeInsets.symmetric(vertical: 5),
//         child: Icon(active, size: 24),
//       ),
//       label: label,
//     );
//   }
//
//   Widget _buildNotificationAction() {
//     return Stack(
//       alignment: Alignment.center,
//       children: [
//         IconButton(
//           icon: const Icon(Icons.notifications_none_rounded, color: AppColors.textPrimary),
//           onPressed: () => context.pushNamed(AppRouteNames.notifications),
//         ),
//         Positioned(
//           top: 14,
//           right: 14,
//           child: Container(
//             height: 7,
//             width: 7,
//             decoration: const BoxDecoration(color: Colors.orange, shape: BoxShape.circle),
//           ),
//         ),
//       ],
//     );
//   }
//
//   void _showBalance(BuildContext context) {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       builder: (context) => const FlcBalancePopover(balance: 1250),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';
import 'package:flurzi_market/routes/app_router.dart';

// --- Clean external widget imports ---
import 'package:flurzi_market/features/wallet/presentation/widgets/flc_balance_pill.dart';
import 'package:flurzi_market/features/wallet/presentation/widgets/flc_balance_popover.dart';

// 🏛️ 2026 Core Components
import 'package:flurzi_market/core/common_widgets/loading_overlay.dart';

// --- FEATURE TAB IMPORTS ---
import 'package:flurzi_market/features/home/presentation/widgets/seller_tabs/seller_overview_tab.dart';
import 'package:flurzi_market/features/home/presentation/widgets/seller_tabs/seller_inventory_tab.dart';
import 'package:flurzi_market/features/home/presentation/widgets/seller_tabs/seller_earnings_tab.dart';
import 'package:flurzi_market/features/home/presentation/widgets/seller_tabs/seller_shop_tab.dart';
import 'package:flurzi_market/features/home/presentation/widgets/seller_tabs/seller_support_tab.dart';

class SellerHomeScreen extends StatefulWidget {
  const SellerHomeScreen({super.key});

  @override
  State<SellerHomeScreen> createState() => _SellerHomeScreenState();
}

class _SellerHomeScreenState extends State<SellerHomeScreen> {
  int _selectedIndex = 0;
  bool _isSyncing = false; // 🏛️ Controls the Merchant Sync Loader

  final List<Widget> _pages = [
    const SellerOverviewTab(),
    const SellerInventoryTab(),
    const SellerEarningsTab(),
    const SellerSupportTab(),
    const SellerShopTab(),
  ];

  final List<String> _titles = [
    "Seller Dashboard",
    "Inventory & Stock",
    "Earnings Insight",
    "Concierge Support",
    "Store Intelligence",
  ];

  // 🏛️ 2026 Merchant Sync Engine
  void _onNavTap(int index) async {
    if (index == _selectedIndex) return;

    setState(() => _isSyncing = true);

    // Context-aware sync messages
    String syncMessage = "SYNCING DATA";
    if (index == 1) syncMessage = "UPDATING INVENTORY";
    if (index == 2) syncMessage = "FETCHING LEDGER";
    if (index == 4) syncMessage = "RECONFIGURING STORE";

    // Premium delay to allow the "Flurzi Crystal" to morph
    await Future.delayed(const Duration(milliseconds: 650));

    if (mounted) {
      setState(() {
        _selectedIndex = index;
        _isSyncing = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // 🏛️ 2026 Seller Identity: A sharp, deep Forest Green
    const Color sellerPrimary = Color(0xFF1B5E20);

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        leadingWidth: 72,
        leading: UnconstrainedBox(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: sellerPrimary.withOpacity(_selectedIndex == 4 ? 1.0 : 0.1),
                width: 1.5,
              ),
            ),
            child: CircleAvatar(
              radius: 17,
              backgroundColor: sellerPrimary.withOpacity(0.05),
              child: const Icon(Icons.storefront_rounded, size: 18, color: sellerPrimary),
            ),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Text(
                _titles[_selectedIndex],
                key: ValueKey(_titles[_selectedIndex]),
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w900,
                  fontSize: 18,
                  letterSpacing: -0.8,
                ),
              ),
            ),
            const Text(
              "ELITE MERCHANT ACCESS", // 🏛️ 2026 branding
              style: TextStyle(
                color: Colors.grey,
                fontSize: 9,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.2,
              ),
            ),
          ],
        ),
        centerTitle: false,
        actions: [
          FlcBalancePill(
            balance: 1250,
            onTap: () => _showBalance(context),
          ),
          const SizedBox(width: 4),
          _buildNotificationAction(),
          const SizedBox(width: 8),
        ],
      ),

      // 🏛️ BODY: Premium Drift + Sync Overlay
      body: Stack(
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 450),
            switchInCurve: Curves.easeOutQuart,
            switchOutCurve: Curves.easeInQuart,
            transitionBuilder: (child, animation) {
              return FadeTransition(
                opacity: animation,
                child: SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0.0, 0.01),
                    end: Offset.zero,
                  ).animate(animation),
                  child: child,
                ),
              );
            },
            child: _pages[_selectedIndex],
          ),

          // 🏛️ MERCHANT SYNC: Triggers on tab change
          if (_isSyncing)
            FlurziOverlay(
              message: _getSyncMessage(_selectedIndex),
            ),
        ],
      ),

      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.background,
          border: Border(
            top: BorderSide(color: AppColors.divider.withOpacity(0.04), width: 1),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onNavTap, // 🏛️ Now using the Sync Engine
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppColors.background,
          selectedItemColor: sellerPrimary,
          unselectedItemColor: AppColors.textSecondary.withOpacity(0.4),
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w900, fontSize: 10),
          unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 10),
          elevation: 0,
          items: [
            _buildNavItem(Icons.analytics_outlined, Icons.analytics_rounded, "Overview"),
            _buildNavItem(Icons.inventory_2_outlined, Icons.inventory_2_rounded, "Inventory"),
            _buildNavItem(Icons.account_balance_outlined, Icons.account_balance_rounded, "Payouts"),
            _buildNavItem(Icons.chat_bubble_outline_rounded, Icons.chat_bubble_rounded, "Support"),
            _buildNavItem(Icons.settings_outlined, Icons.settings_rounded, "Store"),
          ],
        ),
      ),
    );
  }

  // --- HELPER METHODS ---

  String _getSyncMessage(int index) {
    switch (index) {
      case 1: return "CALIBRATING STOCK";
      case 2: return "VERIFYING LEDGER";
      case 4: return "SECURE SETTINGS";
      default: return "RELOADING NODE";
    }
  }

  BottomNavigationBarItem _buildNavItem(IconData icon, IconData active, String label) {
    return BottomNavigationBarItem(
      icon: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Icon(icon, size: 22),
      ),
      activeIcon: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Icon(active, size: 24),
      ),
      label: label,
    );
  }

  Widget _buildNotificationAction() {
    return Stack(
      alignment: Alignment.center,
      children: [
        IconButton(
          icon: const Icon(Icons.notifications_none_rounded, color: AppColors.textPrimary),
          onPressed: () => context.pushNamed(AppRouteNames.notifications),
        ),
        Positioned(
          top: 14,
          right: 14,
          child: Container(
            height: 7,
            width: 7,
            decoration: const BoxDecoration(color: Colors.orange, shape: BoxShape.circle),
          ),
        ),
      ],
    );
  }

  void _showBalance(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const FlcBalancePopover(balance: 1250),
    );
  }
}