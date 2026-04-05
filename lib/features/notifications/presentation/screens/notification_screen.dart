// import 'package:flutter/material.dart';
// import 'package:flurzi_market/core/constants/app_colors.dart';
//
// class NotificationScreen extends StatelessWidget {
//   const NotificationScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       appBar: AppBar(
//         title: const Text("Notifications",
//             style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: AppColors.textPrimary)),
//         backgroundColor: AppColors.background,
//         elevation: 0,
//         centerTitle: false, // Professional left-align
//         actions: [
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 8.0),
//             child: TextButton(
//               onPressed: () {},
//               style: TextButton.styleFrom(foregroundColor: AppColors.primary),
//               child: const Text("Mark all as read",
//                   style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
//             ),
//           ),
//         ],
//       ),
//       body: ListView(
//         physics: const BouncingScrollPhysics(),
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         children: [
//           _sectionLabel("TODAY"),
//           _buildNotificationTile(
//             icon: Icons.shopping_bag_outlined,
//             title: "New Order Received",
//             subtitle: "Customer purchased 'MERN Stack Mastery'.",
//             time: "2m ago",
//             isUnread: true,
//             iconColor: Colors.green,
//           ),
//           _buildNotificationTile(
//             icon: Icons.account_balance_wallet_outlined,
//             title: "Payout Successful",
//             subtitle: "Funds transferred to your linked bank account.",
//             time: "1h ago",
//             isUnread: true,
//             iconColor: AppColors.primary,
//           ),
//
//           const SizedBox(height: 16),
//           _sectionLabel("YESTERDAY"),
//           _buildNotificationTile(
//             icon: Icons.security_outlined,
//             title: "Security Alert",
//             subtitle: "New login detected from Windows (Chrome).",
//             time: "Yesterday",
//             isUnread: false,
//             iconColor: Colors.orange,
//           ),
//           _buildNotificationTile(
//             icon: Icons.auto_awesome_outlined,
//             title: "Campaign Performance",
//             subtitle: "Your 'Flash Sale' ad reached 1.2k new users.",
//             time: "Yesterday",
//             isUnread: false,
//             iconColor: Colors.purple,
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _sectionLabel(String label) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 10, top: 12),
//       child: Text(
//         label,
//         style: TextStyle(
//           fontSize: 10,
//           letterSpacing: 1.2,
//           fontWeight: FontWeight.w800,
//           color: AppColors.textSecondary.withOpacity(0.7),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildNotificationTile({
//     required IconData icon,
//     required String title,
//     required String subtitle,
//     required String time,
//     required bool isUnread,
//     required Color iconColor,
//   }) {
//     return Dismissible(
//       key: UniqueKey(),
//       direction: DismissDirection.endToStart,
//       background: Container(
//         alignment: Alignment.centerRight,
//         padding: const EdgeInsets.only(right: 20),
//         decoration: BoxDecoration(
//           color: Colors.red.withOpacity(0.1),
//           borderRadius: BorderRadius.circular(12),
//         ),
//         child: const Icon(Icons.delete_outline, color: Colors.red),
//       ),
//       child: Container(
//         margin: const EdgeInsets.only(bottom: 8),
//         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
//         decoration: BoxDecoration(
//           color: isUnread ? Colors.white : Colors.white.withOpacity(0.5),
//           borderRadius: BorderRadius.circular(14),
//           border: Border.all(
//             color: isUnread ? AppColors.primary.withOpacity(0.1) : AppColors.divider.withOpacity(0.2),
//           ),
//         ),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             // Icon Container
//             Container(
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: iconColor.withOpacity(0.1),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: Icon(icon, color: iconColor, size: 18),
//             ),
//             const SizedBox(width: 12),
//
//             // Content
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       Expanded(
//                         child: Text(
//                           title,
//                           maxLines: 1,
//                           overflow: TextOverflow.ellipsis,
//                           style: TextStyle(
//                             fontWeight: isUnread ? FontWeight.w800 : FontWeight.w600,
//                             fontSize: 13,
//                             color: AppColors.textPrimary,
//                           ),
//                         ),
//                       ),
//                       Text(
//                         time,
//                         style: TextStyle(fontSize: 10, color: AppColors.textSecondary.withOpacity(0.7)),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 2),
//                   Text(
//                     subtitle,
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                     style: TextStyle(fontSize: 12, color: AppColors.textSecondary, fontWeight: isUnread ? FontWeight.w500 : FontWeight.normal),
//                   ),
//                 ],
//               ),
//             ),
//
//             // Unread Indicator
//             if (isUnread) ...[
//               const SizedBox(width: 8),
//               const CircleAvatar(radius: 3, backgroundColor: AppColors.primary),
//             ],
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';

// 🏛️ Data Model for Filtering
enum NotificationCategory { all, orders, security, promos }

class NotificationItem {
  final IconData icon;
  final String title;
  final String subtitle;
  final String time;
  final bool isUnread;
  final Color iconColor;
  final NotificationCategory category;
  final String dateGroup; // TODAY, YESTERDAY, EARLIER

  NotificationItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.time,
    required this.isUnread,
    required this.iconColor,
    required this.category,
    required this.dateGroup,
  });
}

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  int _activeFilterIndex = 0;
  final List<String> _filters = ["All", "Orders", "Security", "Promos"];

  // 🏛️ Professionally Expanded Mock Data
  final List<NotificationItem> _allNotifications = [
    // --- TODAY ---
    NotificationItem(
      icon: Icons.auto_graph_rounded,
      title: "Revenue Milestone",
      subtitle: "Congratulations! Your sales this week have exceeded \$2,500.",
      time: "12m ago",
      isUnread: true,
      iconColor: Colors.amber[700]!,
      category: NotificationCategory.promos,
      dateGroup: "TODAY",
    ),
    NotificationItem(
      icon: Icons.shopping_bag_rounded,
      title: "New Order Received",
      subtitle: "Customer purchased 'MERN Stack Mastery'. Order #FLZ-9921.",
      time: "32m ago",
      isUnread: true,
      iconColor: Colors.greenAccent[700]!,
      category: NotificationCategory.orders,
      dateGroup: "TODAY",
    ),
    NotificationItem(
      icon: Icons.account_balance_wallet_rounded,
      title: "Payout Successful",
      subtitle: "Funds transferred to your linked Zenith Bank account.",
      time: "2h ago",
      isUnread: true,
      iconColor: AppColors.primary,
      category: NotificationCategory.orders,
      dateGroup: "TODAY",
    ),
    NotificationItem(
      icon: Icons.inventory_2_outlined,
      title: "Low Stock Warning",
      subtitle: "Only 3 units left for 'Ultra-Thin Keyboard Case'.",
      time: "4h ago",
      isUnread: true,
      iconColor: Colors.redAccent,
      category: NotificationCategory.orders,
      dateGroup: "TODAY",
    ),

    // --- YESTERDAY ---
    NotificationItem(
      icon: Icons.security_rounded,
      title: "Security Alert",
      subtitle: "New login detected from Lagos, NG (Chrome on MacOS). Check if this was you.",
      time: "Yesterday",
      isUnread: false,
      iconColor: Colors.orangeAccent[700]!,
      category: NotificationCategory.security,
      dateGroup: "YESTERDAY",
    ),
    NotificationItem(
      icon: Icons.campaign_rounded,
      title: "Marketing Insight",
      subtitle: "Your 'TechDive Special' ad is performing 20% above average. Consider increasing budget.",
      time: "Yesterday",
      isUnread: false,
      iconColor: Colors.purpleAccent,
      category: NotificationCategory.promos,
      dateGroup: "YESTERDAY",
    ),
    NotificationItem(
      icon: Icons.stars_rounded,
      title: "New 5-Star Review",
      subtitle: "A verified buyer left a review: 'The MERN course changed my career!'",
      time: "Yesterday",
      isUnread: false,
      iconColor: Colors.blueAccent,
      category: NotificationCategory.orders,
      dateGroup: "YESTERDAY",
    ),
    NotificationItem(
      icon: Icons.shopping_cart_checkout_rounded,
      title: "Cart Abandoned",
      subtitle: "A user left 'Premium UI Kit' in their cart. Automated recovery email sent.",
      time: "Yesterday",
      isUnread: false,
      iconColor: Colors.deepOrangeAccent,
      category: NotificationCategory.orders,
      dateGroup: "YESTERDAY",
    ),
    NotificationItem(
      icon: Icons.api_rounded,
      title: "Webhook Connectivity",
      subtitle: "Success rate for 'Paystack-Integration' dropped to 98.5%. Monitoring active.",
      time: "Yesterday",
      isUnread: false,
      iconColor: Colors.indigoAccent,
      category: NotificationCategory.security,
      dateGroup: "YESTERDAY",
    ),
    NotificationItem(
      icon: Icons.receipt_long_rounded,
      title: "Tax Statement Ready",
      subtitle: "Your Q1 VAT and PAYE summary is now available for download.",
      time: "Yesterday",
      isUnread: false,
      iconColor: Colors.blueGrey,
      category: NotificationCategory.orders,
      dateGroup: "YESTERDAY",
    ),
    NotificationItem(
      icon: Icons.verified_rounded,
      title: "Top Rated Badge",
      subtitle: "Congratulations! You've been awarded the 'Top Seller' badge for April.",
      time: "Yesterday",
      isUnread: false,
      iconColor: Colors.cyan,
      category: NotificationCategory.promos,
      dateGroup: "YESTERDAY",
    ),

    // --- EARLIER ---
    NotificationItem(
      icon: Icons.card_giftcard_rounded,
      title: "Referral Bonus Credited",
      subtitle: "You earned \$50.00 from the Merchant Referral Program.",
      time: "3 days ago",
      isUnread: false,
      iconColor: Colors.pinkAccent,
      category: NotificationCategory.promos,
      dateGroup: "EARLIER",
    ),
    NotificationItem(
      icon: Icons.update_rounded,
      title: "System Maintenance",
      subtitle: "Flurzi Engine will undergo a scheduled update at 02:00 AM.",
      time: "4 days ago",
      isUnread: false,
      iconColor: Colors.blueGrey,
      category: NotificationCategory.security,
      dateGroup: "EARLIER",
    ),
    NotificationItem(
      icon: Icons.verified_user_rounded,
      title: "Identity Verified",
      subtitle: "Your KYB (Know Your Business) documents have been approved.",
      time: "1 week ago",
      isUnread: false,
      iconColor: Colors.teal,
      category: NotificationCategory.security,
      dateGroup: "EARLIER",
    ),
    NotificationItem(
      icon: Icons.assignment_return_rounded,
      title: "Refund Processed",
      subtitle: "Return request for Order #FLZ-8810 has been finalized.",
      time: "1 week ago",
      isUnread: false,
      iconColor: Colors.redAccent.withOpacity(0.8),
      category: NotificationCategory.orders,
      dateGroup: "EARLIER",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isTablet = screenWidth > 600;

    // 🏛️ Filter Logic
    List<NotificationItem> filteredItems = _allNotifications.where((item) {
      if (_activeFilterIndex == 0) return true; // "All"
      return item.category.name == _filters[_activeFilterIndex].toLowerCase();
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 850),
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              _buildHeader(context, isTablet),

              // 🏛️ FILTER BAR
              SliverPersistentHeader(
                pinned: true,
                delegate: _SliverHeaderDelegate(
                  child: ClipRRect(
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                      child: Container(
                        color: AppColors.background.withOpacity(0.85),
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: _buildFilterBar(),
                      ),
                    ),
                  ),
                ),
              ),

              SliverPadding(
                padding: EdgeInsets.fromLTRB(
                    isTablet ? 24 : 16, 12, isTablet ? 24 : 16, 100
                ),
                sliver: filteredItems.isEmpty
                    ? const SliverFillRemaining(child: Center(child: Text("No alerts found.")))
                    : SliverList(
                  delegate: SliverChildBuilderDelegate(
                        (context, index) {
                      final item = filteredItems[index];
                      bool showLabel = index == 0 || item.dateGroup != filteredItems[index - 1].dateGroup;

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (showLabel) _sectionLabel(item.dateGroup),
                          _buildNotificationTile(item),
                        ],
                      );
                    },
                    childCount: filteredItems.length,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- 🏛️ COMPONENTS ---

  Widget _buildHeader(BuildContext context, bool isTablet) {
    return SliverAppBar(
      floating: true,
      backgroundColor: Colors.transparent,
      elevation: 0,
      title: Text(
        "ALERTS",
        style: TextStyle(
          fontWeight: FontWeight.w900,
          fontSize: isTablet ? 26 : 22,
          letterSpacing: -1.0,
          color: AppColors.textPrimary,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => HapticFeedback.heavyImpact(),
          child: const Text("MARK ALL READ",
              style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: AppColors.primary)),
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _buildFilterBar() {
    return SizedBox(
      height: 38,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: _filters.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          bool isActive = _activeFilterIndex == index;
          return GestureDetector(
            onTap: () {
              setState(() => _activeFilterIndex = index);
              HapticFeedback.mediumImpact();
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              padding: const EdgeInsets.symmetric(horizontal: 24),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isActive ? AppColors.primary : AppColors.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: isActive ? AppColors.primary : AppColors.divider.withOpacity(0.05)),
              ),
              child: Text(
                _filters[index].toUpperCase(),
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  color: isActive ? Colors.white : AppColors.textSecondary,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _sectionLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, top: 16),
      child: Row(
        children: [
          Text(label, style: const TextStyle(fontSize: 9, letterSpacing: 2.0, fontWeight: FontWeight.w900, color: AppColors.primary)),
          const SizedBox(width: 12),
          Expanded(child: Divider(color: AppColors.primary.withOpacity(0.1))),
        ],
      ),
    );
  }

  Widget _buildNotificationTile(NotificationItem item) {
    return Dismissible(
      key: UniqueKey(),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(color: Colors.redAccent.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
        child: const Icon(Icons.delete_sweep_rounded, color: Colors.redAccent),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: item.isUnread ? Colors.white : AppColors.surface.withOpacity(0.5),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: item.isUnread ? AppColors.primary.withOpacity(0.1) : Colors.transparent),
          boxShadow: item.isUnread ? [BoxShadow(color: AppColors.primary.withOpacity(0.04), blurRadius: 20, offset: const Offset(0, 10))] : null,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: item.iconColor.withOpacity(0.08), borderRadius: BorderRadius.circular(14)),
              child: Icon(item.icon, color: item.iconColor, size: 20),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(item.title, style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14, color: item.isUnread ? AppColors.textPrimary : AppColors.textSecondary)),
                      ),
                      Text(item.time, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.textSecondary.withOpacity(0.5))),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(item.subtitle, maxLines: 2, style: TextStyle(fontSize: 12, height: 1.5, color: AppColors.textSecondary.withOpacity(0.8))),
                ],
              ),
            ),
            if (item.isUnread) ...[
              const SizedBox(width: 8),
              const Padding(padding: EdgeInsets.only(top: 6), child: CircleAvatar(radius: 4, backgroundColor: AppColors.primary)),
            ],
          ],
        ),
      ),
    );
  }
}

class _SliverHeaderDelegate extends SliverPersistentHeaderDelegate {
  final Widget child;
  _SliverHeaderDelegate({required this.child});
  @override double get minExtent => 54;
  @override double get maxExtent => 54;
  @override Widget build(context, shrink, overlaps) => child;
  @override bool shouldRebuild(old) => true;
}