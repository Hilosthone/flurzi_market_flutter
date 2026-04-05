// import 'dart:math' as math;
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flurzi_market/core/constants/app_colors.dart';
// import 'package:flurzi_market/features/market/widgets/market_product_card.dart';
// // 🏛️ Import for the consistent ecosystem loader
// import 'package:flurzi_market/core/common_widgets/loading_overlay.dart';
//
// class BuyerMarketTab extends StatefulWidget {
//   const BuyerMarketTab({super.key});
//
//   @override
//   State<BuyerMarketTab> createState() => _BuyerMarketTabState();
// }
//
// class _BuyerMarketTabState extends State<BuyerMarketTab> with SingleTickerProviderStateMixin {
//   int _activeCategoryIndex = 0;
//   bool _isCategoryLoading = false; // 🏛️ Loading state tracker
//   AnimationController? _rotationController;
//
//   final List<String> _categories = [
//     "All Gear", "Laptops", "Keyboards", "Monitors", "Audio", "Desk Setup"
//   ];
//
//   @override
//   void initState() {
//     super.initState();
//     _rotationController = AnimationController(
//       duration: const Duration(seconds: 12),
//       vsync: this,
//     )..repeat();
//   }
//
//   @override
//   void dispose() {
//     _rotationController?.dispose();
//     super.dispose();
//   }
//
//   // --- 🏛️ SECURE DATA HANDSHAKE ---
//   Future<void> _changeCategory(int index) async {
//     if (_activeCategoryIndex == index) return;
//
//     setState(() {
//       _isCategoryLoading = true;
//       _activeCategoryIndex = index;
//     });
//
//     HapticFeedback.mediumImpact();
//
//     // 🏛️ Brief delay to simulate premium data fetching
//     await Future.delayed(const Duration(milliseconds: 800));
//
//     if (mounted) {
//       setState(() => _isCategoryLoading = false);
//       HapticFeedback.lightImpact();
//     }
//   }
//
//   int get _itemCount => (_activeCategoryIndex == 0) ? 12 : 6;
//
//   String _getCategorySub() {
//     switch (_categories[_activeCategoryIndex]) {
//       case "Laptops": return "High-performance workstations";
//       case "Audio": return "Studio-grade immersion";
//       case "Keyboards": return "Tactile precision for coders";
//       case "Monitors": return "Ultra-wide 4K visual mastery";
//       default: return "Curated for peak performance";
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         ListView(
//           physics: const BouncingScrollPhysics(),
//           padding: const EdgeInsets.symmetric(vertical: 24),
//           children: [
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 20.0),
//               child: _buildFeaturedBanner(),
//             ),
//             const SizedBox(height: 24),
//             _buildTrendingMarquee(),
//             const SizedBox(height: 32),
//             _buildCategoryScroller(),
//             const SizedBox(height: 36),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 20.0),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 crossAxisAlignment: CrossAxisAlignment.end,
//                 children: [
//                   AnimatedSwitcher(
//                     duration: const Duration(milliseconds: 300),
//                     child: Column(
//                       key: ValueKey(_activeCategoryIndex),
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           _categories[_activeCategoryIndex],
//                           style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: AppColors.textPrimary, letterSpacing: -0.8),
//                         ),
//                         const SizedBox(height: 4),
//                         Text(_getCategorySub(), style: TextStyle(fontSize: 12, color: Colors.grey.shade500, fontWeight: FontWeight.w500)),
//                       ],
//                     ),
//                   ),
//                   _buildSeeAllButton(),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 20),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 20.0),
//               child: GridView.builder(
//                 key: ValueKey("grid_$_activeCategoryIndex"),
//                 shrinkWrap: true,
//                 physics: const NeverScrollableScrollPhysics(),
//                 gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisCount: 3,
//                   crossAxisSpacing: 12,
//                   mainAxisSpacing: 16,
//                   childAspectRatio: 0.62,
//                 ),
//                 itemCount: _itemCount,
//                 itemBuilder: (context, index) {
//                   return TweenAnimationBuilder<double>(
//                     duration: Duration(milliseconds: 400 + (index * 60)),
//                     tween: Tween(begin: 0.0, end: 1.0),
//                     curve: Curves.easeOutQuart,
//                     builder: (context, value, child) {
//                       return Opacity(
//                         opacity: value,
//                         child: Transform.translate(
//                           offset: Offset(0, 20 * (1 - value)),
//                           child: MarketProductCard(
//                             name: "${_categories[_activeCategoryIndex]} ${index + 1}",
//                             price: "\$${(index + 1) * 75 + 120}",
//                             rating: "4.${9 - (index % 2)}",
//                           ),
//                         ),
//                       );
//                     },
//                   );
//                 },
//               ),
//             ),
//             const SizedBox(height: 40),
//           ],
//         ),
//
//         // 🏛️ DYNAMIC LOADER OVERLAY
//         if (_isCategoryLoading)
//           FlurziOverlay(
//             message: "SYNCING_${_categories[_activeCategoryIndex].toUpperCase()}_VAULT",
//           ),
//       ],
//     );
//   }
//
//   Widget _buildCategoryScroller() {
//     return SizedBox(
//       height: 48,
//       child: ListView.separated(
//         padding: const EdgeInsets.symmetric(horizontal: 20),
//         scrollDirection: Axis.horizontal,
//         physics: const BouncingScrollPhysics(),
//         itemCount: _categories.length,
//         separatorBuilder: (context, index) => const SizedBox(width: 12),
//         itemBuilder: (context, index) {
//           bool isActive = _activeCategoryIndex == index;
//           return GestureDetector(
//             onTap: () => _changeCategory(index), // 🏛️ Hooked to the loading logic
//             child: AnimatedContainer(
//               duration: const Duration(milliseconds: 350),
//               curve: Curves.fastOutSlowIn,
//               padding: const EdgeInsets.symmetric(horizontal: 24),
//               alignment: Alignment.center,
//               decoration: BoxDecoration(
//                 color: isActive ? AppColors.primary : Colors.white,
//                 borderRadius: BorderRadius.circular(16),
//                 border: Border.all(
//                   color: isActive ? AppColors.primary : AppColors.divider.withOpacity(0.1),
//                   width: 1.5,
//                 ),
//                 boxShadow: isActive ? [
//                   BoxShadow(color: AppColors.primary.withOpacity(0.2), blurRadius: 15, offset: const Offset(0, 8))
//                 ] : null,
//               ),
//               child: Text(
//                 _categories[index],
//                 style: TextStyle(
//                   color: isActive ? Colors.white : AppColors.textSecondary,
//                   fontSize: 13,
//                   fontWeight: isActive ? FontWeight.w900 : FontWeight.w600,
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   // --- 🏛️ INTERNAL COMPONENTS ---
//
//   Widget _buildTrendingMarquee() {
//     return Container(
//       height: 38,
//       decoration: BoxDecoration(
//         color: AppColors.primary.withOpacity(0.04),
//         border: Border.symmetric(horizontal: BorderSide(color: AppColors.primary.withOpacity(0.08), width: 0.5)),
//       ),
//       child: ListView.builder(
//         scrollDirection: Axis.horizontal,
//         physics: const BouncingScrollPhysics(),
//         itemBuilder: (context, index) {
//           return Row(
//             children: [
//               const SizedBox(width: 24),
//               const Icon(Icons.bolt_rounded, color: AppColors.primary, size: 16),
//               const SizedBox(width: 8),
//               Text(
//                 "TRENDING IN ${_categories[index % _categories.length].toUpperCase()}",
//                 style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: AppColors.primary, letterSpacing: 1.2),
//               ),
//               const SizedBox(width: 24),
//             ],
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _buildSeeAllButton() {
//     return Material(
//       color: Colors.transparent,
//       child: InkWell(
//         onTap: () => HapticFeedback.lightImpact(),
//         borderRadius: BorderRadius.circular(12),
//         child: Container(
//           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//           decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.08), borderRadius: BorderRadius.circular(12)),
//           child: const Text("See All", style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w900, fontSize: 12)),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildFeaturedBanner() {
//     return Container(
//       height: 200,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(32),
//         boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.2), blurRadius: 30, offset: const Offset(0, 15))],
//       ),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(32),
//         child: Stack(
//           children: [
//             Container(decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFF1E293B), Color(0xFF020617)], begin: Alignment.topLeft, end: Alignment.bottomRight))),
//             if (_rotationController != null)
//               Positioned(
//                 right: -50, top: -20,
//                 child: AnimatedBuilder(
//                   animation: _rotationController!,
//                   builder: (context, child) => Transform.rotate(angle: _rotationController!.value * 2 * math.pi, child: child),
//                   child: Opacity(opacity: 0.08, child: Icon(Icons.blur_circular_rounded, color: Colors.white, size: 280)),
//                 ),
//               ),
//             Padding(
//               padding: const EdgeInsets.all(32.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   const Text("ELITE HARDWARE", style: TextStyle(color: AppColors.primary, fontSize: 11, fontWeight: FontWeight.w900, letterSpacing: 3)),
//                   const SizedBox(height: 12),
//                   const Text("Level Up Your\nWorkspace.", style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900, height: 1.1, letterSpacing: -1.2)),
//                   const SizedBox(height: 24),
//                   ElevatedButton(
//                     onPressed: () => HapticFeedback.mediumImpact(),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: AppColors.primary,
//                       foregroundColor: Colors.white,
//                       padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
//                       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//                     ),
//                     child: const Text("Explore Gear", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13)),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';
import 'package:flurzi_market/features/market/widgets/market_product_card.dart';
import 'package:flurzi_market/core/common_widgets/loading_overlay.dart';

class BuyerMarketTab extends StatefulWidget {
  const BuyerMarketTab({super.key});

  @override
  State<BuyerMarketTab> createState() => _BuyerMarketTabState();
}

class _BuyerMarketTabState extends State<BuyerMarketTab> with SingleTickerProviderStateMixin {
  int _activeCategoryIndex = 0;
  bool _isCategoryLoading = false;
  late AnimationController _rotationController;
  final ScrollController _scrollController = ScrollController();

  final List<String> _categories = [
    "All Gear", "Laptops", "Keyboards", "Monitors", "Audio", "Desk Setup"
  ];

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      duration: const Duration(seconds: 20),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _rotationController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _changeCategory(int index) async {
    if (_activeCategoryIndex == index) return;

    setState(() {
      _isCategoryLoading = true;
      _activeCategoryIndex = index;
    });

    HapticFeedback.selectionClick();

    // 🏛️ 2026 Data Sync Simulation
    await Future.delayed(const Duration(milliseconds: 650));

    if (mounted) {
      setState(() => _isCategoryLoading = false);
      HapticFeedback.lightImpact();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          RefreshIndicator(
            onRefresh: () async => await Future.delayed(const Duration(seconds: 1)),
            color: AppColors.primary,
            edgeOffset: 80,
            child: CustomScrollView(
              controller: _scrollController,
              physics: const BouncingScrollPhysics(),
              slivers: [
                // 🏛️ PARALLAX FEATURED SECTION
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                    child: _buildFeaturedBanner(),
                  ),
                ),

                SliverToBoxAdapter(child: const SizedBox(height: 24)),
                SliverToBoxAdapter(child: _buildTrendingMarquee()),
                SliverToBoxAdapter(child: const SizedBox(height: 32)),

                // 🏛️ STICKY CATEGORY NAV WITH GLASS EFFECT
                SliverPersistentHeader(
                  pinned: true,
                  delegate: _SliverHeaderDelegate(
                    child: ClipRRect(
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                        child: Container(
                          color: Theme.of(context).scaffoldBackgroundColor.withOpacity(0.7),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: _buildCategoryScroller(),
                        ),
                      ),
                    ),
                  ),
                ),

                SliverToBoxAdapter(child: const SizedBox(height: 24)),

                // 🏛️ PRODUCT GRID SECTION
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  sliver: SliverToBoxAdapter(child: _buildSectionHeader()),
                ),

                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
                  sliver: _isCategoryLoading
                      ? _buildShimmerGrid()
                      : _buildProductSliverGrid(),
                ),
              ],
            ),
          ),

          if (_isCategoryLoading)
            const FlurziOverlay(message: "RE-INDEXING VAULT"),
        ],
      ),
    );
  }

  // --- 🏛️ INTERNAL COMPONENTS ---

  Widget _buildProductSliverGrid() {
    return SliverGrid(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 20,
        childAspectRatio: 0.58,
      ),
      delegate: SliverChildBuilderDelegate(
            (context, index) {
          return TweenAnimationBuilder<double>(
            duration: Duration(milliseconds: 300 + (index * 40)),
            tween: Tween(begin: 0.0, end: 1.0),
            curve: Curves.easeOutQuart,
            builder: (context, value, child) {
              return Opacity(
                opacity: value,
                child: Transform.translate(
                  offset: Offset(0, 10 * (1 - value)),
                  child: MarketProductCard(
                    name: "${_categories[_activeCategoryIndex]} ${index + 1}",
                    price: "${(index + 1) * 95 + 400} FLC",
                    rating: "4.${9 - (index % 2)}",
                  ),
                ),
              );
            },
          );
        },
        childCount: (_activeCategoryIndex == 0) ? 12 : 6,
      ),
    );
  }

  Widget _buildShimmerGrid() {
    return SliverGrid(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 20,
        childAspectRatio: 0.58,
      ),
      delegate: SliverChildBuilderDelegate(
            (context, index) => Container(
          decoration: BoxDecoration(
            color: AppColors.surface.withOpacity(0.4),
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        childCount: 6,
      ),
    );
  }

  Widget _buildFeaturedBanner() {
    return Container(
      height: 220,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
              color: AppColors.primary.withOpacity(0.15),
              blurRadius: 40,
              offset: const Offset(0, 20)
          )
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(32),
        child: Stack(
          children: [
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF0F172A), Color(0xFF020617), Color(0xFF0F172A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),

            Positioned(
              right: -50, top: -50,
              child: AnimatedBuilder(
                animation: _rotationController,
                builder: (context, child) {
                  return Transform.rotate(
                    angle: _rotationController.value * 2 * math.pi,
                    child: Opacity(
                      opacity: 0.12,
                      child: const Icon(
                          Icons.blur_on_rounded,
                          size: 380,
                          color: AppColors.primary
                      ),
                    ),
                  );
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildStatusChip("PRIME_VAULT"),
                  const SizedBox(height: 16),
                  const Text(
                    "Ultimate\nProductivity.",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                      height: 1.0,
                      letterSpacing: -1.5,
                    ),
                  ),
                  const SizedBox(height: 24),
                  _buildPremiumButton(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPremiumButton() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 10))
        ],
      ),
      child: ElevatedButton(
        onPressed: () => HapticFeedback.heavyImpact(),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("ENTER VAULT", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 11, letterSpacing: 1.5)),
            SizedBox(width: 8),
            Icon(Icons.keyboard_double_arrow_right_rounded, size: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.primary.withOpacity(0.2))
      ),
      child: Text(
          text,
          style: const TextStyle(color: AppColors.primary, fontSize: 9, fontWeight: FontWeight.w900, letterSpacing: 2)
      ),
    );
  }

  Widget _buildCategoryScroller() {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: _categories.length,
        separatorBuilder: (context, index) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          bool isActive = _activeCategoryIndex == index;
          return GestureDetector(
            onTap: () => _changeCategory(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeOutQuart,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isActive ? AppColors.primary : Colors.transparent,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: isActive ? AppColors.primary : AppColors.textSecondary.withOpacity(0.1),
                  width: 1.5,
                ),
              ),
              child: Text(
                _categories[index],
                style: TextStyle(
                  color: isActive ? Colors.white : AppColors.textSecondary,
                  fontSize: 12,
                  fontWeight: isActive ? FontWeight.w900 : FontWeight.w600,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTrendingMarquee() {
    return Container(
      height: 34,
      color: AppColors.primary.withOpacity(0.02),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) => Row(
          children: [
            const SizedBox(width: 24),
            Text(
              "• LIVE_MARKET_INDEX: ${(_rotationController.value * 100).toStringAsFixed(2)}",
              style: TextStyle(fontSize: 8, fontWeight: FontWeight.w900, color: AppColors.primary.withOpacity(0.6), letterSpacing: 1.5),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(_categories[_activeCategoryIndex].toUpperCase(), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, letterSpacing: -0.5)),
            const SizedBox(height: 4),
            Container(height: 3, width: 30, decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(2))),
          ],
        ),
        TextButton(
            onPressed: () => HapticFeedback.lightImpact(),
            child: const Text("BROWSE ALL", style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: AppColors.primary))
        ),
      ],
    );
  }
}

class _SliverHeaderDelegate extends SliverPersistentHeaderDelegate {
  final Widget child;
  _SliverHeaderDelegate({required this.child});

  @override
  double get minExtent => 68;
  @override
  double get maxExtent => 68;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) => child;

  @override
  bool shouldRebuild(_SliverHeaderDelegate oldDelegate) => true;
}