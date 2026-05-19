import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:travel_companion/core/theme/theme.dart';
import 'package:travel_companion/core/widgets/ai_companion_fab.dart';
import 'package:travel_companion/feature/ai_chat/ai_chat_modal.dart';
import 'package:travel_companion/feature/home/home_screen.dart';
import 'package:travel_companion/feature/itinerary/itinerary_screen.dart';
import 'package:travel_companion/feature/memory/memory_screen.dart';
import 'package:travel_companion/feature/memory/memory_diary_list_screen.dart';
import 'package:travel_companion/feature/memory/memory_timeline_screen.dart';
import 'package:travel_companion/feature/memory/memory_expenses_screen.dart';
import 'package:travel_companion/feature/plan/plan_screen.dart';
import 'package:travel_companion/feature/plan/plan_recommendation_screen.dart';
import 'package:travel_companion/feature/plan/plan_checklist_screen.dart';
import 'package:travel_companion/feature/plan/plan_budget_screen.dart';
import 'package:travel_companion/feature/plan/plan_weather_outfit_screen.dart';
import 'package:travel_companion/feature/plan/plan_ai_planner_screen.dart';
import 'package:travel_companion/feature/profile/profile_screen.dart';
import 'package:travel_companion/feature/scenic_player/scenic_player_screen.dart';
import 'package:travel_companion/feature/traveling/passport_screen.dart';
import 'package:travel_companion/feature/traveling/traveling_screen.dart';
import 'package:travel_companion/feature/traveling/checkin_screen.dart';

/// 5个底部Tab的路径
class AppRoutes {
  static const home = '/';
  static const plan = '/plan';
  static const itinerary = '/itinerary';
  static const memory = '/memory';
  static const profile = '/profile';

  static const traveling = '/traveling';
  static const passport = '/passport';
  static const checkin = '/checkin';
  static const scenicPlayer = '/scenic-player';

  // 规划子页面
  static const planRecommendation = '/plan/recommendation';
  static const planChecklist = '/plan/checklist';
  static const planBudget = '/plan/budget';
  static const planWeatherOutfit = '/plan/weather-outfit';
  static const planAiPlanner = '/plan/ai-planner';

  // 回忆子页面
  static const memoryDiaryList = '/memory/diary-list';
  static const memoryTimeline = '/memory/timeline';
  static const memoryExpenses = '/memory/expenses';
}

final _router = GoRouter(
  initialLocation: AppRoutes.home,
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return ScaffoldWithNavBar(child: child, location: state.uri.path);
      },
      routes: [
        GoRoute(
          path: AppRoutes.home,
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          path: AppRoutes.plan,
          builder: (context, state) => const PlanScreen(),
        ),
        GoRoute(
          path: AppRoutes.itinerary,
          builder: (context, state) => const ItineraryScreen(),
        ),
        GoRoute(
          path: AppRoutes.memory,
          builder: (context, state) => const MemoryScreen(),
        ),
        GoRoute(
          path: AppRoutes.profile,
          builder: (context, state) => const ProfileScreen(),
        ),
      ],
    ),
    // 全屏页面（不在Shell内）
    GoRoute(
      path: AppRoutes.traveling,
      builder: (context, state) => const TravelingScreen(),
    ),
    GoRoute(
      path: AppRoutes.passport,
      builder: (context, state) => const PassportScreen(),
    ),
    GoRoute(
      path: AppRoutes.checkin,
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>?;
        return CheckinScreen(
          spotName: extra?['spotName'] as String? ?? '未知景点',
          city: extra?['city'] as String? ?? '未知城市',
          country: extra?['country'] as String? ?? '未知国家',
          imageUrl: extra?['imageUrl'] as String?,
          viewMode: extra?['viewMode'] as bool? ?? false,
          note: extra?['note'] as String?,
          checkinTime: extra?['checkinTime'] != null
              ? DateTime.tryParse(extra!['checkinTime'] as String)
              : null,
        );
      },
    ),
    GoRoute(
      path: AppRoutes.scenicPlayer,
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>?;
        return ScenicPlayerScreen(
          title: extra?['title'] as String? ?? '浅草寺',
          enTitle: extra?['enTitle'] as String? ?? 'Asakusa Temple',
          imageUrl: extra?['imageUrl'] as String? ??
              'https://images.unsplash.com/photo-1583248369069-9d91f1640fe6?auto=format&fit=crop&w=900&q=80',
        );
      },
    ),
    // 规划子页面
    GoRoute(
      path: AppRoutes.planRecommendation,
      builder: (context, state) => const PlanRecommendationScreen(),
    ),
    GoRoute(
      path: AppRoutes.planChecklist,
      builder: (context, state) => const PlanChecklistScreen(),
    ),
    GoRoute(
      path: AppRoutes.planBudget,
      builder: (context, state) => const PlanBudgetScreen(),
    ),
    GoRoute(
      path: AppRoutes.planWeatherOutfit,
      builder: (context, state) => const PlanWeatherOutfitScreen(),
    ),
    GoRoute(
      path: AppRoutes.planAiPlanner,
      builder: (context, state) => const PlanAiPlannerScreen(),
    ),
    // 回忆子页面
    GoRoute(
      path: AppRoutes.memoryDiaryList,
      builder: (context, state) => const MemoryDiaryListScreen(),
    ),
    GoRoute(
      path: AppRoutes.memoryTimeline,
      builder: (context, state) => const MemoryTimelineScreen(),
    ),
    GoRoute(
      path: AppRoutes.memoryExpenses,
      builder: (context, state) => const MemoryExpensesScreen(),
    ),
  ],
);

/// 包含底部Tab栏 + AI浮动按钮的Shell
class ScaffoldWithNavBar extends StatelessWidget {
  const ScaffoldWithNavBar({
    super.key,
    required this.child,
    required this.location,
  });

  final Widget child;
  final String location;

  static const _tabs = <_TabDef>[
    _TabDef(AppRoutes.home, Icons.explore_outlined, Icons.explore, '首页'),
    _TabDef(AppRoutes.plan, Icons.assignment_outlined, Icons.assignment, '规划'),
    _TabDef(AppRoutes.itinerary, Icons.calendar_today_outlined, Icons.calendar_today, '行程'),
    _TabDef(AppRoutes.memory, Icons.image_outlined, Icons.image, '回忆'),
    _TabDef(AppRoutes.profile, Icons.person_outline, Icons.person, '我的'),
  ];

  int get _currentIndex {
    final i = _tabs.indexWhere((t) => t.path == location);
    return i < 0 ? 0 : i;
  }

  bool get _showFab =>
      location == AppRoutes.home || location == AppRoutes.itinerary;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          child,
          if (_showFab)
            Positioned(
              right: 16,
              bottom: 16,
              child: AiCompanionFab(
                onTap: () => AiChatModal.show(context),
              ),
            ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 12,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 60,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                for (var i = 0; i < _tabs.length; i++)
                  _NavItem(
                    tab: _tabs[i],
                    active: i == _currentIndex,
                    onTap: () => context.go(_tabs[i].path),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TabDef {
  final String path;
  final IconData icon;
  final IconData activeIcon;
  final String label;
  const _TabDef(this.path, this.icon, this.activeIcon, this.label);
}

class _NavItem extends StatelessWidget {
  final _TabDef tab;
  final bool active;
  final VoidCallback onTap;

  const _NavItem({
    required this.tab,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = active ? AppColors.primary : AppColors.textMuted;
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 活跃指示器小圆点
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: active ? 4 : 0,
              height: active ? 4 : 0,
              margin: const EdgeInsets.only(bottom: 4),
              decoration: BoxDecoration(
                gradient: active
                    ? const LinearGradient(colors: AppColors.gradientPrimary)
                    : null,
                shape: BoxShape.circle,
              ),
            ),
            Icon(active ? tab.activeIcon : tab.icon, size: 24, color: color),
            const SizedBox(height: 3),
            Text(
              tab.label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TravelCompanionApp extends StatelessWidget {
  const TravelCompanionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: '旅伴',
      theme: AppTheme.lightTheme,
      themeMode: ThemeMode.light,
      routerConfig: _router,
      debugShowCheckedModeBanner: false,
    );
  }
}
