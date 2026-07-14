import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:travel_companion/core/model/activity.dart';
import 'package:travel_companion/app.dart';
import 'package:travel_companion/core/theme/theme.dart';
import 'package:travel_companion/core/widgets/gradient_background.dart';
import 'package:travel_companion/core/widgets/tc_section_header.dart';
import 'package:travel_companion/core/widgets/tc_top_bar.dart';
import 'package:travel_companion/data/repository/trip_repository.dart';
import 'package:travel_companion/feature/ai_chat/ai_chat_modal.dart';
import 'widgets/distance_card.dart';
import 'widgets/current_destination_card.dart';
import 'widgets/tools_grid.dart';
import 'widgets/today_progress_list.dart';
import 'widgets/broadcast_panel.dart';

class TravelingScreen extends ConsumerWidget {
  const TravelingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activities = ref.watch(todayActivitiesProvider);

    final next = activities.firstWhere(
      (a) => a.status == ActivityStatus.ongoing,
      orElse: () => activities.firstWhere(
        (a) => a.status == ActivityStatus.upcoming,
        orElse: () => activities.first,
      ),
    );

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GradientBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              TcTopBar(
                titleText: '旅行中',
                trailing: GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('地图视图开发中，敬请期待'),
                        backgroundColor: AppColors.primary,
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppRadius.lg),
                        ),
                      ),
                    );
                  },
                  child: const Icon(Icons.map_outlined, color: AppColors.textPrimary),
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 80),
                  children: [
                    const DistanceCard(walkingMinutes: 8, meters: 600),
                    const SizedBox(height: 12),
                    CurrentDestinationCard(activity: next),
                    const SizedBox(height: 24),
                    const ToolsGrid(),
                    const SizedBox(height: 24),
                    // 赛博护照入口
                    _PassportEntryCard(
                      onTap: () => context.push(AppRoutes.passport),
                    ),
                    const SizedBox(height: 24),
                    const BroadcastPanel(),
                    const SizedBox(height: 24),
                    TcSectionHeader(
                      title: '今日行程',
                      action: '查看完整行程',
                      onTap: () => context.go(AppRoutes.itinerary),
                    ),
                    const SizedBox(height: 12),
                    TodayProgressList(activities: activities, ref: ref),
                    const SizedBox(height: 16),
                    // AI 横幅 — 渐变版
                    GestureDetector(
                      onTap: () => AiChatModal.show(context),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 14),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: AppColors.gradientPrimary,
                          ),
                          borderRadius: BorderRadius.circular(AppRadius.pill),
                          boxShadow: AppShadows.fab,
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.smart_toy_outlined,
                                size: 18, color: Colors.white),
                            SizedBox(width: 8),
                            Text(
                              'AI 旅伴 · 有问题问我吧',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PassportEntryCard extends StatelessWidget {
  final VoidCallback onTap;

  const _PassportEntryCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              Color(0xFF1E3A5F),
              Color(0xFF2D5A87),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(AppRadius.lg),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF2D5A87).withOpacity(0.3),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: const Icon(
                Icons.flight_takeoff,
                color: Colors.white,
                size: 24,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '旅伴护照',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '已到访 3 个国家 · 6 枚印章 · 4 个徽章',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white.withOpacity(0.75),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: const Icon(
                Icons.arrow_forward_ios,
                color: Colors.white,
                size: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
