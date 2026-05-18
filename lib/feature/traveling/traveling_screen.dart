import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:travel_companion/core/model/activity.dart';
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

class TravelingScreen extends ConsumerWidget {
  const TravelingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trip = ref.watch(activeTripProvider);
    final activities =
        trip.days.isEmpty ? <Activity>[] : trip.days.first.activities;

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
              const TcTopBar(
                titleText: '旅行中',
                trailing: Icon(Icons.map_outlined, color: AppColors.textPrimary),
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
                    TcSectionHeader(
                      title: '今日行程',
                      action: '查看完整行程',
                      onTap: () {},
                    ),
                    const SizedBox(height: 12),
                    TodayProgressList(activities: activities),
                    const SizedBox(height: 16),
                    // AI 横幅 — 渐变版
                    GestureDetector(
                      onTap: () => AiChatModal.show(context),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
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
                            Icon(Icons.smart_toy_outlined, size: 18, color: Colors.white),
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
