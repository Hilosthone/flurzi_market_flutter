import 'package:flutter/material.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';
import 'package:flurzi_market/core/common_widgets/global_drawer.dart';
import 'package:flurzi_market/features/home/presentation/widgets/universal_search_delegate.dart';

// Import the new tab widgets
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

  // 7.7 - 7.10: Fully integrated feature tabs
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
      drawer: const GlobalDrawer(),
      appBar: AppBar(
        title: Text(
          _titles[_selectedIndex],
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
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
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded),
            onPressed: () {},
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
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textSecondary,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home_rounded),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view_outlined),
            activeIcon: Icon(Icons.grid_view_rounded),
            label: "Explore",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long_outlined),
            activeIcon: Icon(Icons.receipt_long_rounded),
            label: "Orders",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            activeIcon: Icon(Icons.shopping_cart_rounded),
            label: "Cart",
          ),
        ],
      ),
    );
  }
}