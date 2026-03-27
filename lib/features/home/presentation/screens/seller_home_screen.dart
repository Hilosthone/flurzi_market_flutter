import 'package:flutter/material.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';
import 'package:flurzi_market/core/common_widgets/global_drawer.dart';
import 'package:flurzi_market/features/home/presentation/widgets/universal_search_delegate.dart';

// Import Section 8 feature tabs
import 'package:flurzi_market/features/home/presentation/widgets/seller_tabs/seller_overview_tab.dart';

class SellerHomeScreen extends StatefulWidget {
  const SellerHomeScreen({super.key});

  @override
  State<SellerHomeScreen> createState() => _SellerHomeScreenState();
}

class _SellerHomeScreenState extends State<SellerHomeScreen> {
  int _selectedIndex = 0;

  // 8.1 - 8.3: Fully injected feature tabs
  final List<Widget> _pages = [
    const SellerOverviewTab(), // Handles 8.1 Dashboard and 8.2 Sales Preview
    const Center(child: _SellerPlaceholder(title: "Inventory", icon: Icons.inventory_2_outlined)),
    const Center(child: _SellerPlaceholder(title: "Earnings & Payouts", icon: Icons.payments_outlined)),
    const Center(child: _SellerPlaceholder(title: "Store Settings", icon: Icons.storefront_outlined)),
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

      // 7.13: Global Mode-Switching Drawer
      drawer: const GlobalDrawer(),

      appBar: AppBar(
        title: Text(
          _titles[_selectedIndex],
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          // 7.11: Universal Search for Inventory/Orders
          IconButton(
            icon: const Icon(Icons.search_rounded),
            onPressed: () {
              showSearch(
                context: context,
                delegate: UniversalSearchDelegate(),
              );
            },
          ),
          // Quick access to Analytics / 8.1 Insights
          IconButton(
            icon: const Icon(Icons.analytics_outlined),
            onPressed: () {
              // TODO: Navigate to detailed insights screen
            },
          ),
        ],
      ),

      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: _pages[_selectedIndex],
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.surface,
        selectedItemColor: Colors.green.shade600, // Success/Merchant Green
        unselectedItemColor: AppColors.textSecondary,
        showUnselectedLabels: true,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
        unselectedLabelStyle: const TextStyle(fontSize: 12),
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
    );
  }
}

// Internal placeholder for upcoming merchant features
class _SellerPlaceholder extends StatelessWidget {
  final String title;
  final IconData icon;
  const _SellerPlaceholder({required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 64, color: AppColors.textSecondary.withOpacity(0.3)),
        const SizedBox(height: 16),
        Text(
          "$title Screen",
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textSecondary),
        ),
        const SizedBox(height: 8),
        const Text("This module is currently being finalized."),
      ],
    );
  }
}