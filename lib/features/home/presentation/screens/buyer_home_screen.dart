//
//
// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:flurzi_market/core/constants/app_colors.dart';
// import 'package:flurzi_market/routes/app_router.dart';
//
// // --- External Widget Imports ---
// import 'package:flurzi_market/features/wallet/presentation/widgets/flc_balance_pill.dart';
// import 'package:flurzi_market/features/wallet/presentation/widgets/flc_balance_popover.dart';
//
// // --- Feature-First Tab Imports ---
// import 'package:flurzi_market/features/home/presentation/widgets/buyer_tabs/buyer_market_tab.dart';
// import 'package:flurzi_market/features/home/presentation/widgets/buyer_tabs/buyer_explore_tab.dart';
// import 'package:flurzi_market/features/home/presentation/widgets/buyer_tabs/buyer_orders_tab.dart';
// import 'package:flurzi_market/features/home/presentation/widgets/buyer_tabs/buyer_cart_tab.dart';
// import 'package:flurzi_market/features/profile/presentation/screens/profile_screen.dart';
//
// class BuyerHomeScreen extends StatefulWidget {
//   const BuyerHomeScreen({super.key});
//
//   @override
//   State<BuyerHomeScreen> createState() => _BuyerHomeScreenState();
// }
//
// class _BuyerHomeScreenState extends State<BuyerHomeScreen> {
//   int _selectedIndex = 0;
//
//   final List<Widget> _pages = [
//     const BuyerMarketTab(),
//     const BuyerExploreTab(),
//     const BuyerOrdersTab(),
//     const BuyerCartTab(),
//     const ProfileScreen(),
//   ];
//
//   // 🏛️ 2026 DESIGN: Dynamic titles that feel "alive"
//   final List<String> _navTitles = [
//     "Flurzi",
//     "Discover",
//     "My Orders",
//     "Your Cart",
//     "Profile",
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.background,
//
//       // --- APP BAR: ULTRA-CLEAN TRANSLUCENT FEEL ---
//       appBar: AppBar(
//         backgroundColor: AppColors.background,
//         elevation: 0,
//         scrolledUnderElevation: 0,
//         leadingWidth: 70,
//         leading: UnconstrainedBox(
//           child: GestureDetector(
//             onTap: () => setState(() => _selectedIndex = 4),
//             child: AnimatedContainer(
//               duration: const Duration(milliseconds: 200),
//               padding: const EdgeInsets.all(2),
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 border: Border.all(
//                     color: _selectedIndex == 4 ? AppColors.primary : AppColors.primary.withOpacity(0.1),
//                     width: 1.5
//                 ),
//               ),
//               child: const CircleAvatar(
//                 radius: 16,
//                 backgroundColor: AppColors.surface,
//                 child: Icon(Icons.person_rounded, size: 18, color: AppColors.primary),
//               ),
//             ),
//           ),
//         ),
//         title: AnimatedSwitcher(
//           duration: const Duration(milliseconds: 300),
//           child: Text(
//             _navTitles[_selectedIndex],
//             key: ValueKey<int>(_selectedIndex),
//             style: const TextStyle(
//               color: AppColors.primary,
//               fontWeight: FontWeight.w900,
//               fontSize: 22,
//               letterSpacing: -1.2,
//             ),
//           ),
//         ),
//         centerTitle: false,
//         actions: [
//           FlcBalancePill(
//             balance: 150,
//             onTap: () => _showBalancePopover(context),
//           ),
//           const SizedBox(width: 4),
//           Stack(
//             alignment: Alignment.center,
//             children: [
//               IconButton(
//                 icon: const Icon(Icons.notifications_none_rounded, color: AppColors.textPrimary, size: 24),
//                 onPressed: () => context.pushNamed(AppRouteNames.notifications),
//               ),
//               // 🏛️ Subtle 2026 indicator
//               Positioned(
//                 top: 14,
//                 right: 14,
//                 child: Container(
//                   height: 8,
//                   width: 8,
//                   decoration: BoxDecoration(
//                     color: Colors.redAccent,
//                     shape: BoxShape.circle,
//                     border: Border.all(color: AppColors.background, width: 1.5),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(width: 8),
//         ],
//       ),
//
//       // --- BODY: PREMIUM LAYERED TRANSITION ---
//       body: AnimatedSwitcher(
//         duration: const Duration(milliseconds: 400),
//         switchInCurve: Curves.easeOutQuart,
//         switchOutCurve: Curves.easeInQuart,
//         transitionBuilder: (Widget child, Animation<double> animation) {
//           return FadeTransition(
//             opacity: animation,
//             child: SlideTransition(
//               position: Tween<Offset>(
//                 begin: const Offset(0.0, 0.02), // Subtly rises from the bottom
//                 end: Offset.zero,
//               ).animate(animation),
//               child: child,
//             ),
//           );
//         },
//         child: _pages[_selectedIndex],
//       ),
//
//       // --- BOTTOM NAVIGATION: THE "DOCK" FEEL ---
//       bottomNavigationBar: Container(
//         decoration: BoxDecoration(
//           color: AppColors.background,
//           border: Border(
//             top: BorderSide(
//               color: AppColors.divider.withOpacity(0.05), // Nearly invisible border
//               width: 1,
//             ),
//           ),
//         ),
//         child: BottomNavigationBar(
//           currentIndex: _selectedIndex,
//           onTap: (index) => setState(() => _selectedIndex = index),
//           type: BottomNavigationBarType.fixed,
//           backgroundColor: AppColors.background,
//           selectedItemColor: AppColors.primary,
//           unselectedItemColor: AppColors.textSecondary.withOpacity(0.4),
//           showSelectedLabels: true,
//           showUnselectedLabels: true,
//           selectedLabelStyle: const TextStyle(
//               fontWeight: FontWeight.w900,
//               fontSize: 10,
//               letterSpacing: 0.2
//           ),
//           unselectedLabelStyle: const TextStyle(
//               fontWeight: FontWeight.w700,
//               fontSize: 10
//           ),
//           elevation: 0,
//           items: [
//             _buildNavItem(Icons.grid_view_outlined, Icons.grid_view_rounded, "Market"),
//             _buildNavItem(Icons.explore_outlined, Icons.explore_rounded, "Explore"),
//             _buildNavItem(Icons.receipt_long_outlined, Icons.receipt_long_rounded, "Orders"),
//             _buildNavItem(Icons.shopping_bag_outlined, Icons.shopping_bag_rounded, "Cart"),
//             _buildNavItem(Icons.account_circle_outlined, Icons.account_circle_rounded, "Account"),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // 🏛️ HELPER: Standardized Nav Item with extra breathing room
//   BottomNavigationBarItem _buildNavItem(IconData icon, IconData activeIcon, String label) {
//     return BottomNavigationBarItem(
//       icon: Padding(
//         padding: const EdgeInsets.only(bottom: 4, top: 6),
//         child: Icon(icon, size: 22),
//       ),
//       activeIcon: Padding(
//         padding: const EdgeInsets.only(bottom: 4, top: 6),
//         child: Icon(activeIcon, size: 24), // Slightly larger when active
//       ),
//       label: label,
//     );
//   }
//
//   void _showBalancePopover(BuildContext context) {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       builder: (context) => const FlcBalancePopover(balance: 150),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';
import 'package:flurzi_market/routes/app_router.dart';

// --- External Widget Imports ---
import 'package:flurzi_market/features/wallet/presentation/widgets/flc_balance_pill.dart';
import 'package:flurzi_market/features/wallet/presentation/widgets/flc_balance_popover.dart';

// 🏛️ 2026 Core Components
import 'package:flurzi_market/core/common_widgets/loading_overlay.dart';

// --- Feature-First Tab Imports ---
import 'package:flurzi_market/features/home/presentation/widgets/buyer_tabs/buyer_market_tab.dart';
import 'package:flurzi_market/features/home/presentation/widgets/buyer_tabs/buyer_explore_tab.dart';
import 'package:flurzi_market/features/home/presentation/widgets/buyer_tabs/buyer_orders_tab.dart';
import 'package:flurzi_market/features/home/presentation/widgets/buyer_tabs/buyer_cart_tab.dart';
import 'package:flurzi_market/features/profile/presentation/screens/profile_screen.dart';

class BuyerHomeScreen extends StatefulWidget {
  const BuyerHomeScreen({super.key});

  @override
  State<BuyerHomeScreen> createState() => _BuyerHomeScreenState();
}

class _BuyerHomeScreenState extends State<BuyerHomeScreen> {
  int _selectedIndex = 0;
  bool _isSwitching = false; // 🏛️ Tracks the transition state

  final List<Widget> _pages = [
    const BuyerMarketTab(),
    const BuyerExploreTab(),
    const BuyerOrdersTab(),
    const BuyerCartTab(),
    const ProfileScreen(),
  ];

  final List<String> _navTitles = [
    "Flurzi Market",
    "Discover",
    "My Orders",
    "Your Cart",
    "Account Settings",
  ];

  // 🏛️ 2026 Navigation Engine
  // Triggers the special loader during tab transitions
  void _onNavTap(int index) async {
    if (index == _selectedIndex) return;

    setState(() {
      _isSwitching = true;
    });

    // 🏛️ Artificial "Sync" delay to show off the custom loader
    // In production, this can be replaced by actual data fetching logic
    await Future.delayed(const Duration(milliseconds: 600));

    if (mounted) {
      setState(() {
        _selectedIndex = index;
        _isSwitching = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        leadingWidth: 70,
        leading: UnconstrainedBox(
          child: GestureDetector(
            onTap: () => _onNavTap(4),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                    color: _selectedIndex == 4 ? AppColors.primary : AppColors.primary.withOpacity(0.1),
                    width: 1.5
                ),
              ),
              child: const CircleAvatar(
                radius: 16,
                backgroundColor: AppColors.surface,
                child: Icon(Icons.person_rounded, size: 18, color: AppColors.primary),
              ),
            ),
          ),
        ),
        title: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: Column(
            key: ValueKey<int>(_selectedIndex),
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _navTitles[_selectedIndex],
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w900,
                  fontSize: 20,
                  letterSpacing: -0.8,
                ),
              ),
              const Text(
                "SECURE NODE",
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 9,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.5,
                ),
              ),
            ],
          ),
        ),
        actions: [
          FlcBalancePill(
            balance: 150,
            onTap: () => _showBalancePopover(context),
          ),
          const SizedBox(width: 4),
          _buildNotificationIcon(),
          const SizedBox(width: 8),
        ],
      ),

      // --- BODY: LAYERED WITH OVERLAY ---
      body: Stack(
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 400),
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

          // 🏛️ TRIGGER: The Flurzi Crystal Loader on Tab Switch
          if (_isSwitching)
            const FlurziOverlay(message: "SYNCING DATA"),
        ],
      ),

      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.background,
          border: Border(
            top: BorderSide(color: AppColors.divider.withOpacity(0.05), width: 1),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onNavTap, // Use the new engine
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppColors.background,
          selectedItemColor: AppColors.primary,
          unselectedItemColor: AppColors.textSecondary.withOpacity(0.4),
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w900, fontSize: 10),
          unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 10),
          elevation: 0,
          items: [
            _buildNavItem(Icons.grid_view_outlined, Icons.grid_view_rounded, "Market"),
            _buildNavItem(Icons.explore_outlined, Icons.explore_rounded, "Explore"),
            _buildNavItem(Icons.receipt_long_outlined, Icons.receipt_long_rounded, "Orders"),
            _buildNavItem(Icons.shopping_bag_outlined, Icons.shopping_bag_rounded, "Cart"),
            _buildNavItem(Icons.account_circle_outlined, Icons.account_circle_rounded, "Account"),
          ],
        ),
      ),
    );
  }

  // --- REFACTORED HELPERS ---

  Widget _buildNotificationIcon() {
    return Stack(
      alignment: Alignment.center,
      children: [
        IconButton(
          icon: const Icon(Icons.notifications_none_rounded, color: AppColors.textPrimary, size: 24),
          onPressed: () => context.pushNamed(AppRouteNames.notifications),
        ),
        Positioned(
          top: 14,
          right: 14,
          child: Container(
            height: 8,
            width: 8,
            decoration: BoxDecoration(
              color: Colors.redAccent,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.background, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }

  BottomNavigationBarItem _buildNavItem(IconData icon, IconData activeIcon, String label) {
    return BottomNavigationBarItem(
      icon: Padding(
        padding: const EdgeInsets.only(bottom: 4, top: 6),
        child: Icon(icon, size: 22),
      ),
      activeIcon: Padding(
        padding: const EdgeInsets.only(bottom: 4, top: 6),
        child: Icon(activeIcon, size: 24),
      ),
      label: label,
    );
  }

  void _showBalancePopover(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const FlcBalancePopover(balance: 150),
    );
  }
}