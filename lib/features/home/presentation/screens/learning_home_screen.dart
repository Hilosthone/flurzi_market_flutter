// import 'package:flutter/material.dart';
// import 'package:flurzi_market/core/constants/app_colors.dart';
// import 'package:flurzi_market/core/common_widgets/global_drawer.dart';
// import 'package:flurzi_market/features/home/presentation/widgets/universal_search_delegate.dart';
//
// class LearningHomeScreen extends StatefulWidget {
//   const LearningHomeScreen({super.key});
//
//   @override
//   State<LearningHomeScreen> createState() => _LearningHomeScreenState();
// }
//
// class _LearningHomeScreenState extends State<LearningHomeScreen> {
//   int _selectedIndex = 0;
//
//   // 🏛️ Placeholder widgets - Soon to be Bento-style dashboards
//   final List<Widget> _pages = [
//     const Center(child: Text("Curated Course Library")),
//     const Center(child: Text("Active Learning Tracks")),
//     const Center(child: Text("Verified Credentials")),
//     const Center(child: Text("Find Expert Instructors")),
//   ];
//
//   final List<String> _titles = [
//     "Skill Academy",
//     "Continuous Learning",
//     "Achievements",
//     "Expert Mentors",
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     // 🏛️ 2026 Learning Identity: Sophisticated Tech Cyan/Teal
//     const Color learningPrimary = Color(0xFF00ACC1);
//
//     return Scaffold(
//       backgroundColor: AppColors.background,
//
//       // 7.13: Global Mode-Switching Drawer
//       drawer: const GlobalDrawer(),
//
//       appBar: AppBar(
//         backgroundColor: AppColors.background,
//         elevation: 0,
//         scrolledUnderElevation: 0,
//         leading: Builder(
//           builder: (context) => IconButton(
//             icon: const Icon(Icons.menu_open_rounded, color: AppColors.textPrimary),
//             onPressed: () => Scaffold.of(context).openDrawer(),
//           ),
//         ),
//         title: AnimatedSwitcher(
//           duration: const Duration(milliseconds: 300),
//           child: Column(
//             key: ValueKey(_titles[_selectedIndex]),
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 _titles[_selectedIndex],
//                 style: const TextStyle(
//                   color: AppColors.textPrimary,
//                   fontWeight: FontWeight.w900,
//                   fontSize: 20,
//                   letterSpacing: -1.0,
//                 ),
//               ),
//               Text(
//                 "Flurzi Intelligence",
//                 style: TextStyle(
//                   color: learningPrimary.withOpacity(0.8),
//                   fontSize: 10,
//                   fontWeight: FontWeight.w800,
//                   letterSpacing: 0.5,
//                 ),
//               ),
//             ],
//           ),
//         ),
//         centerTitle: false,
//         actions: [
//           // 7.11: Universal Search with 2026 Stylings
//           IconButton(
//             icon: const Icon(Icons.search_rounded, color: AppColors.textPrimary),
//             onPressed: () {
//               showSearch(
//                 context: context,
//                 delegate: UniversalSearchDelegate(),
//               );
//             },
//           ),
//           IconButton(
//             icon: const Icon(Icons.bookmark_outline_rounded, color: AppColors.textPrimary),
//             onPressed: () {
//               // TODO: Navigate to Saved Courses
//             },
//           ),
//           const SizedBox(width: 8),
//         ],
//       ),
//
//       // 🏛️ BODY: Premium Layered Drift Transition
//       body: AnimatedSwitcher(
//         duration: const Duration(milliseconds: 400),
//         switchInCurve: Curves.easeOutQuart,
//         switchOutCurve: Curves.easeInQuart,
//         transitionBuilder: (Widget child, Animation<double> animation) {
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
//             top: BorderSide(
//               color: AppColors.divider.withOpacity(0.05),
//               width: 1,
//             ),
//           ),
//         ),
//         child: BottomNavigationBar(
//           currentIndex: _selectedIndex,
//           onTap: (index) => setState(() => _selectedIndex = index),
//           type: BottomNavigationBarType.fixed,
//           backgroundColor: AppColors.background,
//           selectedItemColor: learningPrimary,
//           unselectedItemColor: AppColors.textSecondary.withOpacity(0.4),
//           selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w900, fontSize: 10),
//           unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 10),
//           elevation: 0,
//           items: [
//             _buildNavItem(Icons.auto_stories_outlined, Icons.auto_stories_rounded, "Library"),
//             _buildNavItem(Icons.play_circle_outline_rounded, Icons.play_circle_filled_rounded, "Class"),
//             _buildNavItem(Icons.workspace_premium_outlined, Icons.workspace_premium_rounded, "Certs"),
//             _buildNavItem(Icons.person_search_outlined, Icons.person_search_rounded, "Tutors"),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // 🏛️ HELPER: Standardized Nav Item with Breathing Room
//   BottomNavigationBarItem _buildNavItem(IconData icon, IconData activeIcon, String label) {
//     return BottomNavigationBarItem(
//       icon: Padding(
//         padding: const EdgeInsets.only(bottom: 4, top: 6),
//         child: Icon(icon, size: 22),
//       ),
//       activeIcon: Padding(
//         padding: const EdgeInsets.only(bottom: 4, top: 6),
//         child: Icon(activeIcon, size: 24),
//       ),
//       label: label,
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';
import 'package:flurzi_market/routes/app_router.dart';
import 'package:flurzi_market/core/common_widgets/global_drawer.dart';
import 'package:flurzi_market/features/home/presentation/widgets/universal_search_delegate.dart';

// 🏛️ 2026 Core Components
import 'package:flurzi_market/core/common_widgets/loading_overlay.dart';

class LearningHomeScreen extends StatefulWidget {
  const LearningHomeScreen({super.key});

  @override
  State<LearningHomeScreen> createState() => _LearningHomeScreenState();
}

class _LearningHomeScreenState extends State<LearningHomeScreen> {
  int _selectedIndex = 0;
  bool _isSyncing = false; // 🏛️ Tracks Intelligence Sync state

  // Placeholder widgets - Ready for Bento-style dashboards
  final List<Widget> _pages = [
    const Center(child: Text("Curated Course Library")),
    const Center(child: Text("Active Learning Tracks")),
    const Center(child: Text("Verified Credentials")),
    const Center(child: Text("Find Expert Instructors")),
  ];

  final List<String> _titles = [
    "Skill Academy",
    "Continuous Learning",
    "Achievements",
    "Expert Mentors",
  ];

  // 🏛️ Intelligence Sync Engine
  void _onNavTap(int index) async {
    if (index == _selectedIndex) return;

    setState(() => _isSyncing = true);

    // Artificial sync for the "Intelligence" feel
    await Future.delayed(const Duration(milliseconds: 600));

    if (mounted) {
      setState(() {
        _selectedIndex = index;
        _isSyncing = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // 🏛️ 2026 Learning Identity: Sophisticated Tech Cyan
    const Color learningPrimary = Color(0xFF00ACC1);

    return Scaffold(
      backgroundColor: AppColors.background,
      drawer: const GlobalDrawer(),

      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu_open_rounded, color: AppColors.textPrimary),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: Column(
            key: ValueKey(_titles[_selectedIndex]),
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _titles[_selectedIndex],
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w900,
                  fontSize: 20,
                  letterSpacing: -1.0,
                ),
              ),
              const Text(
                "FLURZI INTELLIGENCE",
                style: TextStyle(
                  color: learningPrimary,
                  fontSize: 9,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.5,
                ),
              ),
            ],
          ),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.search_rounded, color: AppColors.textPrimary),
            onPressed: () => showSearch(context: context, delegate: UniversalSearchDelegate()),
          ),
          IconButton(
            icon: const Icon(Icons.bookmark_outline_rounded, color: AppColors.textPrimary),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),

      // 🏛️ BODY: Premium Layered Transition + Sync Overlay
      body: Stack(
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 400),
            switchInCurve: Curves.easeOutQuart,
            switchOutCurve: Curves.easeInQuart,
            transitionBuilder: (Widget child, Animation<double> animation) {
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

          // 🏛️ ACADEMY SYNC: Shows during tab transitions
          if (_isSyncing)
            FlurziOverlay(
              message: _getLearningSyncMessage(_selectedIndex),
            ),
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
          onTap: _onNavTap,
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppColors.background,
          selectedItemColor: learningPrimary,
          unselectedItemColor: AppColors.textSecondary.withOpacity(0.4),
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w900, fontSize: 10),
          unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 10),
          elevation: 0,
          items: [
            _buildNavItem(Icons.auto_stories_outlined, Icons.auto_stories_rounded, "Library"),
            _buildNavItem(Icons.play_circle_outline_rounded, Icons.play_circle_filled_rounded, "Class"),
            _buildNavItem(Icons.workspace_premium_outlined, Icons.workspace_premium_rounded, "Certs"),
            _buildNavItem(Icons.person_search_outlined, Icons.person_search_rounded, "Tutors"),
          ],
        ),
      ),
    );
  }

  // --- HELPER LOGIC ---

  String _getLearningSyncMessage(int index) {
    switch (index) {
      case 0: return "FETCHING CURRICULUM";
      case 1: return "RESUMING SESSIONS";
      case 2: return "VERIFYING CREDENTIALS";
      case 3: return "LOCATING MENTORS";
      default: return "SYNCING ACADEMY";
    }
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
}