import 'package:flutter/material.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';
import 'package:flurzi_market/core/common_widgets/global_drawer.dart';
import 'package:flurzi_market/features/home/presentation/widgets/universal_search_delegate.dart';

// Feature-First Tab Imports
import 'package:flurzi_market/features/home/presentation/widgets/buyer_tabs/buyer_market_tab.dart';
import 'package:flurzi_market/features/home/presentation/widgets/buyer_tabs/buyer_explore_tab.dart';
import 'package:flurzi_market/features/home/presentation/widgets/buyer_tabs/buyer_orders_tab.dart';
import 'package:flurzi_market/features/home/presentation/widgets/buyer_tabs/buyer_cart_tab.dart';

class BuyerHomeScreen extends StatefulWidget {
  const BuyerHomeScreen({super.key});

  @override
  State<BuyerHomeScreen> createState() => _BuyerHomeScreenState();
}

class _BuyerHomeScreenState extends State<BuyerHomeScreen> {
  int _selectedIndex = 0;

  // 7.7 - 7.10: Core feature modules
  final List<Widget> _pages = [
    const BuyerMarketTab(),
    const BuyerExploreTab(),
    const BuyerOrdersTab(),
    const BuyerCartTab(),
  ];

  final List<String> _titles = [
    "Flurzi Market",
    "Explore Categories",
    "My Orders",
    "Shopping Cart",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      // 7.13: Global Multi-Mode Drawer
      drawer: const GlobalDrawer(),

      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: Text(
            _titles[_selectedIndex],
            key: ValueKey(_titles[_selectedIndex]),
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
              letterSpacing: -0.5,
            ),
          ),
        ),
        centerTitle: false, // Professional left-aligned title
        actions: [
          // 7.11: Universal Search Integration
          IconButton(
            icon: const Icon(Icons.search_rounded, color: AppColors.textPrimary),
            onPressed: () => showSearch(
              context: context,
              delegate: UniversalSearchDelegate(),
            ),
          ),

          // Notifications with modern badge placeholder
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.notifications_none_rounded, color: AppColors.textPrimary),
                onPressed: () {},
              ),
              Positioned(
                right: 12,
                top: 12,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Colors.redAccent,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 8),
        ],
      ),

      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 400),
        switchInCurve: Curves.easeOutQuart,
        switchOutCurve: Curves.easeInQuart,
        child: _pages[_selectedIndex],
      ),

      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) => setState(() => _selectedIndex = index),
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppColors.surface,
          selectedItemColor: AppColors.primary,
          unselectedItemColor: AppColors.textSecondary.withOpacity(0.6),
          showUnselectedLabels: true,
          selectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 12,
            letterSpacing: 0.2,
          ),
          unselectedLabelStyle: const TextStyle(fontSize: 12),
          elevation: 0,
          items: [
            const BottomNavigationBarItem(
              icon: Icon(Icons.grid_view_rounded), // Standard Marketplace Icon
              activeIcon: Icon(Icons.grid_view_rounded),
              label: "Market",
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.explore_outlined),
              activeIcon: Icon(Icons.explore_rounded),
              label: "Explore",
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.local_mall_outlined),
              activeIcon: Icon(Icons.local_mall_rounded),
              label: "Orders",
            ),
            BottomNavigationBarItem(
              icon: Badge(
                label: const Text("3"), // Dynamic cart count placeholder
                backgroundColor: AppColors.primary,
                child: const Icon(Icons.shopping_cart_outlined),
              ),
              activeIcon: const Icon(Icons.shopping_cart_rounded),
              label: "Cart",
            ),
          ],
        ),
      ),
    );
  }
}