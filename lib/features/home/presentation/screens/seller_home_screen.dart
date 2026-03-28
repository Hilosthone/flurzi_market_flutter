import 'package:flutter/material.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';
import 'package:flurzi_market/core/common_widgets/global_drawer.dart';
import 'package:flurzi_market/features/home/presentation/widgets/universal_search_delegate.dart';

// --- FEATURE TAB IMPORTS ---
import 'package:flurzi_market/features/home/presentation/widgets/seller_tabs/seller_overview_tab.dart';
import 'package:flurzi_market/features/home/presentation/widgets/seller_tabs/seller_inventory_tab.dart';
import 'package:flurzi_market/features/home/presentation/widgets/seller_tabs/seller_earnings_tab.dart';
import 'package:flurzi_market/features/home/presentation/widgets/seller_tabs/seller_shop_tab.dart';

class SellerHomeScreen extends StatefulWidget {
  const SellerHomeScreen({super.key});

  @override
  State<SellerHomeScreen> createState() => _SellerHomeScreenState();
}

class _SellerHomeScreenState extends State<SellerHomeScreen> {
  int _selectedIndex = 0;

  // 🏛️ The Source of Truth - All 4 tabs are active
  final List<Widget> _pages = [
    const SellerOverviewTab(),  // Dashboard (Index 0)
    const SellerInventoryTab(), // Inventory (Index 1)
    const SellerEarningsTab(),  // Earnings (Index 2)
    const SellerShopTab(),      // Shop/Settings (Index 3)
  ];

  final List<String> _titles = [
    "Seller Dashboard",
    "Product Inventory",
    "Earnings & Payouts",
    "Store Settings",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      drawer: const GlobalDrawer(),
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Text(
          _titles[_selectedIndex],
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w900,
            letterSpacing: -0.5,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search_rounded),
            onPressed: () => showSearch(
              context: context,
              delegate: UniversalSearchDelegate(),
            ),
          ),
          // 📊 Quick Analytics Shortcut
          IconButton(
            icon: const Icon(Icons.insights_rounded, size: 22),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),

      // 🔄 Switcher for seamless transitions
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        switchInCurve: Curves.easeInOut,
        switchOutCurve: Curves.easeInOut,
        child: KeyedSubtree(
          key: ValueKey<int>(_selectedIndex),
          child: _pages[_selectedIndex],
        ),
      ),

      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: Colors.black.withOpacity(0.05))),
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) => setState(() => _selectedIndex = index),
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppColors.surface,
          selectedItemColor: Colors.green.shade700,
          unselectedItemColor: AppColors.textSecondary,
          selectedFontSize: 12,
          unselectedFontSize: 12,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard_outlined),
              activeIcon: Icon(Icons.dashboard_rounded),
              label: "Dashboard",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.inventory_2_outlined),
              activeIcon: Icon(Icons.inventory_2_rounded),
              label: "Inventory",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.payments_outlined),
              activeIcon: Icon(Icons.payments_rounded),
              label: "Earnings",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.storefront_outlined),
              activeIcon: Icon(Icons.storefront_rounded),
              label: "Shop",
            ),
          ],
        ),
      ),
    );
  }
}