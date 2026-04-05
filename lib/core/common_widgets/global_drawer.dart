// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:flurzi_market/core/constants/app_colors.dart';
// import 'package:flurzi_market/routes/app_router.dart';
//
// class GlobalDrawer extends StatelessWidget {
//   const GlobalDrawer({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     // Get current route to highlight active mode
//     final String location = GoRouterState.of(context).uri.path;
//
//     return Drawer(
//       backgroundColor: AppColors.background,
//       elevation: 0,
//       width: MediaQuery.of(context).size.width * 0.82, // Professional width
//       child: Column(
//         children: [
//           // 🏛️ CUSTOM ELITE HEADER
//           _buildEliteHeader(context),
//
//           Expanded(
//             child: SingleChildScrollView(
//               physics: const BouncingScrollPhysics(),
//               child: Column(
//                 children: [
//                   const SizedBox(height: 20),
//
//                   // 🏛️ MODE SWITCHING SECTION
//                   _drawerSectionTitle("Ecosystem Navigation"),
//                   _drawerItem(
//                     context: context,
//                     icon: Icons.shopping_bag_rounded,
//                     label: "Buyer Marketplace",
//                     color: AppColors.primary,
//                     isActive: location.contains('buyer'),
//                     onTap: () => context.goNamed(AppRouteNames.buyerHome),
//                   ),
//                   _drawerItem(
//                     context: context,
//                     icon: Icons.storefront_rounded,
//                     label: "Seller Dashboard",
//                     color: Colors.greenAccent.shade700,
//                     isActive: location.contains('seller'),
//                     onTap: () => context.goNamed(AppRouteNames.sellerHome),
//                   ),
//                   _drawerItem(
//                     context: context,
//                     icon: Icons.school_rounded,
//                     label: "Learning Hub",
//                     color: Colors.orangeAccent.shade700,
//                     isActive: location.contains('learning'),
//                     onTap: () => context.goNamed(AppRouteNames.learningHome),
//                   ),
//
//                   const Padding(
//                     padding: EdgeInsets.symmetric(horizontal: 24, vertical: 15),
//                     child: Divider(color: AppColors.divider, thickness: 0.8),
//                   ),
//
//                   // 🏛️ ACCOUNT MANAGEMENT
//                   _drawerSectionTitle("Personal Space"),
//                   _drawerItem(
//                     context: context,
//                     icon: Icons.person_rounded,
//                     label: "Elite Profile",
//                     onTap: () => _navigate(context, AppRouteNames.profile),
//                   ),
//                   _drawerItem(
//                     context: context,
//                     icon: Icons.notifications_rounded,
//                     label: "Global Notifications",
//                     onTap: () => _navigate(context, AppRouteNames.notifications),
//                   ),
//                   _drawerItem(
//                     context: context,
//                     icon: Icons.settings_suggest_rounded,
//                     label: "System Settings",
//                     onTap: () => _navigate(context, AppRouteNames.settings),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//
//           // 🏛️ FOOTER ACTIONS
//           Padding(
//             padding: const EdgeInsets.all(20.0),
//             child: Column(
//               children: [
//                 _drawerItem(
//                   context: context,
//                   icon: Icons.help_center_rounded,
//                   label: "Concierge & Support",
//                   onTap: () => _navigate(context, AppRouteNames.support),
//                 ),
//                 const SizedBox(height: 8),
//                 _drawerItem(
//                   context: context,
//                   icon: Icons.power_settings_new_rounded,
//                   label: "Secure Logout",
//                   color: Colors.redAccent,
//                   onTap: () => context.goNamed(AppRouteNames.welcome),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // 🏛️ Custom Professional Header
//   Widget _buildEliteHeader(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.fromLTRB(24, 60, 24, 24),
//       decoration: BoxDecoration(
//         color: AppColors.primary.withOpacity(0.04),
//         border: const Border(bottom: BorderSide(color: AppColors.divider, width: 0.5)),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Container(
//                 padding: const EdgeInsets.all(3),
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   border: Border.all(color: AppColors.primary, width: 2),
//                 ),
//                 child: const CircleAvatar(
//                   radius: 32,
//                   backgroundColor: AppColors.primary,
//                   child: Icon(Icons.person_rounded, color: Colors.white, size: 35),
//                 ),
//               ),
//               const Spacer(),
//               IconButton(
//                 onPressed: () => Navigator.pop(context),
//                 icon: const Icon(Icons.close_fullscreen_rounded, size: 20, color: AppColors.textSecondary),
//               ),
//             ],
//           ),
//           const SizedBox(height: 20),
//           const Text(
//             "Hilosthone Sulyman",
//             style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.w900,
//               color: AppColors.textPrimary,
//               letterSpacing: -0.5,
//             ),
//           ),
//           const Text(
//             "Executive Full-Stack Developer",
//             style: TextStyle(
//               fontSize: 13,
//               fontWeight: FontWeight.w600,
//               color: AppColors.primary,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _drawerSectionTitle(String title) {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(24, 16, 24, 12),
//       child: Align(
//         alignment: Alignment.centerLeft,
//         child: Text(
//           title.toUpperCase(),
//           style: TextStyle(
//             fontSize: 10,
//             fontWeight: FontWeight.w900,
//             color: AppColors.textSecondary.withOpacity(0.5),
//             letterSpacing: 2.0,
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _drawerItem({
//     required BuildContext context,
//     required IconData icon,
//     required String label,
//     required VoidCallback onTap,
//     Color? color,
//     bool isActive = false,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
//       child: ListTile(
//         selected: isActive,
//         selectedTileColor: (color ?? AppColors.primary).withOpacity(0.08),
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
//         leading: Icon(
//             icon,
//             color: isActive ? (color ?? AppColors.primary) : (color?.withOpacity(0.7) ?? AppColors.textPrimary.withOpacity(0.7)),
//             size: 22
//         ),
//         title: Text(
//           label,
//           style: TextStyle(
//             color: isActive ? (color ?? AppColors.primary) : (color ?? AppColors.textPrimary),
//             fontWeight: isActive ? FontWeight.w900 : FontWeight.w600,
//             fontSize: 14,
//           ),
//         ),
//         onTap: onTap,
//       ),
//     );
//   }
//
//   void _navigate(BuildContext context, String routeName) {
//     Navigator.pop(context); // Always close drawer first for smooth transition
//     context.pushNamed(routeName);
//   }
// }

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';
import 'package:flurzi_market/routes/app_router.dart';

// 🏛️ 2026 Core Components for the "Sync" effect
import 'package:flurzi_market/core/common_widgets/loading_overlay.dart';

class GlobalDrawer extends StatefulWidget {
  const GlobalDrawer({super.key});

  @override
  State<GlobalDrawer> createState() => _GlobalDrawerState();
}

class _GlobalDrawerState extends State<GlobalDrawer> {
  bool _isSwitchingMode = false;

  // 🏛️ The Mode Switcher Engine
  // This triggers the global loader when moving between Market/Seller/Learning
  void _switchEcosystem(BuildContext context, String routeName, String message) async {
    Navigator.pop(context); // Close drawer first

    setState(() => _isSwitchingMode = true);

    // Show the "reconfiguring" state
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => FlurziOverlay(message: message),
    );

    // Artificial sync delay for premium feel
    await Future.delayed(const Duration(milliseconds: 800));

    if (mounted) {
      Navigator.pop(context); // Remove overlay
      context.goNamed(routeName);
    }
  }

  @override
  Widget build(BuildContext context) {
    final String location = GoRouterState.of(context).uri.path;

    return Drawer(
      backgroundColor: AppColors.background,
      elevation: 0,
      width: MediaQuery.of(context).size.width * 0.82,
      child: Column(
        children: [
          _buildEliteHeader(context),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  const SizedBox(height: 20),

                  // 🏛️ ECOSYSTEM NAVIGATION (The "Big Three")
                  _drawerSectionTitle("Ecosystem Navigation"),
                  _drawerItem(
                    context: context,
                    icon: Icons.shopping_bag_rounded,
                    label: "Buyer Marketplace",
                    color: AppColors.primary,
                    isActive: location.contains('buyer'),
                    onTap: () => _switchEcosystem(context, AppRouteNames.buyerHome, "LOADING MARKET"),
                  ),
                  _drawerItem(
                    context: context,
                    icon: Icons.storefront_rounded,
                    label: "Seller Dashboard",
                    color: const Color(0xFF00C853), // 2026 Success Green
                    isActive: location.contains('seller'),
                    onTap: () => _switchEcosystem(context, AppRouteNames.sellerHome, "SYNCING INVENTORY"),
                  ),
                  _drawerItem(
                    context: context,
                    icon: Icons.school_rounded,
                    label: "Learning Hub",
                    color: const Color(0xFF00ACC1), // The Education Teal we used earlier
                    isActive: location.contains('learning'),
                    onTap: () => _switchEcosystem(context, AppRouteNames.learningHome, "INITIATING ACADEMY"),
                  ),

                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 15),
                    child: Divider(color: AppColors.divider, thickness: 0.5),
                  ),

                  // 🏛️ PERSONAL MANAGEMENT
                  _drawerSectionTitle("Personal Space"),
                  _drawerItem(
                    context: context,
                    icon: Icons.person_outline_rounded,
                    label: "Elite Profile",
                    onTap: () => _navigate(context, AppRouteNames.profile),
                  ),
                  _drawerItem(
                    context: context,
                    icon: Icons.notifications_none_rounded,
                    label: "Global Notifications",
                    onTap: () => _navigate(context, AppRouteNames.notifications),
                  ),
                  _drawerItem(
                    context: context,
                    icon: Icons.settings_outlined,
                    label: "System Settings",
                    onTap: () => _navigate(context, AppRouteNames.settings),
                  ),
                ],
              ),
            ),
          ),

          // 🏛️ FOOTER
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                _drawerItem(
                  context: context,
                  icon: Icons.help_outline_rounded,
                  label: "Concierge & Support",
                  onTap: () => _navigate(context, AppRouteNames.support),
                ),
                const SizedBox(height: 8),
                _drawerItem(
                  context: context,
                  icon: Icons.power_settings_new_rounded,
                  label: "Secure Logout",
                  color: Colors.redAccent,
                  onTap: () => context.goNamed(AppRouteNames.welcome),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEliteHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 60, 24, 24),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(bottom: BorderSide(color: AppColors.divider.withOpacity(0.05), width: 1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.primary, width: 1.5),
                ),
                child: const CircleAvatar(
                  radius: 30,
                  backgroundColor: AppColors.background,
                  child: Icon(Icons.person_rounded, color: AppColors.primary, size: 30),
                ),
              ),
              const Spacer(),
              // 🏛️ 2026 Micro-Label
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  "VERIFIED ELITE",
                  style: TextStyle(fontSize: 8, fontWeight: FontWeight.w900, color: AppColors.primary, letterSpacing: 1),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            "Hilosthone Sulyman",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.textPrimary, letterSpacing: -0.5),
          ),
          const Text(
            "Executive Developer • Ilorin, NG",
            style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _drawerSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 12),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title.toUpperCase(),
          style: TextStyle(
            fontSize: 9,
            fontWeight: FontWeight.w900,
            color: AppColors.textSecondary.withOpacity(0.4),
            letterSpacing: 2.5,
          ),
        ),
      ),
    );
  }

  Widget _drawerItem({
    required BuildContext context,
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    Color? color,
    bool isActive = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
      child: ListTile(
        selected: isActive,
        selectedTileColor: (color ?? AppColors.primary).withOpacity(0.08),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        leading: Icon(
            icon,
            color: isActive ? (color ?? AppColors.primary) : (color?.withOpacity(0.6) ?? AppColors.textPrimary.withOpacity(0.6)),
            size: 20
        ),
        title: Text(
          label,
          style: TextStyle(
            color: isActive ? (color ?? AppColors.primary) : (color ?? AppColors.textPrimary),
            fontWeight: isActive ? FontWeight.w900 : FontWeight.w700,
            fontSize: 13,
          ),
        ),
        onTap: onTap,
      ),
    );
  }

  void _navigate(BuildContext context, String routeName) {
    Navigator.pop(context);
    context.pushNamed(routeName);
  }
}