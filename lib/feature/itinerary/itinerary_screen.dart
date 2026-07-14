import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:travel_companion/core/model/activity.dart';
import 'package:travel_companion/core/model/checkin_point.dart';
import 'package:travel_companion/core/model/live_alert.dart';
import 'package:travel_companion/core/theme/theme.dart';
import 'package:travel_companion/core/widgets/gradient_background.dart';
import 'package:travel_companion/core/widgets/tc_card.dart';
import 'package:travel_companion/core/widgets/tc_net_image.dart';
import 'package:travel_companion/core/widgets/tc_section_header.dart';
import 'package:travel_companion/core/widgets/tc_top_bar.dart';
import 'package:travel_companion/data/repository/dashboard_repository.dart';
import 'package:travel_companion/data/repository/trip_repository.dart';
import 'package:travel_companion/app.dart';

class ItineraryScreen extends ConsumerWidget {
  const ItineraryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final alerts = ref.watch(liveAlertsProvider);
    final checkins = ref.watch(checkinPointsProvider);
    final activities = ref.watch(todayActivitiesProvider);
    final completion = ref.watch(todayTaskCompletionProvider);

    final activeAlerts = alerts.where((a) => !a.dismissed).toList();

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GradientBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              TcTopBar(
                showBack: false,
                backgroundColor: Colors.transparent,
                title: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('东京之旅', style: AppTypography.h3),
                    const SizedBox(width: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: AppColors.gradientPrimary),
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                      ),
                      child: const Text('Day 2', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.white)),
                    ),
                  ],
                ),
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
                  child: const Icon(Icons.map_outlined, size: 20, color: AppColors.textPrimary),
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
                  children: [
                    // Dashboard 头部 — 进度环
                    _DashboardHeader(done: completion.done, total: completion.total),
                    const SizedBox(height: 16),
                    // 实时播报
                    if (activeAlerts.isNotEmpty) ...[
                      _LiveAlertStrip(alerts: activeAlerts, ref: ref),
                      const SizedBox(height: 16),
                    ],
                    // 今日任务
                    TcSectionHeader(
                      title: '今日任务',
                      action: '${completion.done}/${completion.total}',
                      onTap: () => context.push('/itinerary'),
                    ),
                    const SizedBox(height: 12),
                    _TodayTaskList(activities: activities, ref: ref),
                    const SizedBox(height: 24),
                    // 打卡点
                    TcSectionHeader(
                      title: '打卡点',
                      action: '${checkins.where((c) => c.checkedIn).length}/${checkins.length}',
                      onTap: null,
                    ),
                    const SizedBox(height: 12),
                    _CheckinSection(checkins: checkins, ref: ref),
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

/// Dashboard 进度环
class _DashboardHeader extends StatelessWidget {
  final int done;
  final int total;
  const _DashboardHeader({required this.done, required this.total});

  @override
  Widget build(BuildContext context) {
    final progress = total > 0 ? done / total : 0.0;
    return TcCard(
      padding: const EdgeInsets.all(24),
      child: Row(
        children: [
          SizedBox(
            width: 64,
            height: 64,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 64,
                  height: 64,
                  child: CircularProgressIndicator(
                    value: progress,
                    strokeWidth: 6,
                    backgroundColor: AppColors.primaryBg,
                    valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                    strokeCap: StrokeCap.round,
                  ),
                ),
                Text(
                  '${(progress * 100).toInt()}%',
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.primary),
                ),
              ],
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('今日进度', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
                const SizedBox(height: 4),
                Text(
                  '已完成 $done 项，还剩 ${total - done} 项待体验',
                  style: const TextStyle(fontSize: 13, color: AppColors.textMuted),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _StatusDot(color: AppColors.primary, label: '已完成 $done'),
                    const SizedBox(width: 16),
                    _StatusDot(color: AppColors.accent, label: '进行中 1'),
                    const SizedBox(width: 16),
                    _StatusDot(color: AppColors.textPlaceholder, label: '待办 ${total - done - 1}'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusDot extends StatelessWidget {
  final Color color;
  final String label;
  const _StatusDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 6, height: 6, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 10, color: AppColors.textMuted)),
      ],
    );
  }
}

/// 实时播报条
class _LiveAlertStrip extends StatelessWidget {
  final List<LiveAlert> alerts;
  final WidgetRef ref;
  const _LiveAlertStrip({required this.alerts, required this.ref});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: alerts.take(2).map((alert) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: alert.type.bgColor,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(color: alert.type.color.withOpacity(0.2)),
          ),
          child: Row(
            children: [
              Icon(alert.type.icon, size: 18, color: alert.type.color),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  alert.message,
                  style: TextStyle(fontSize: 13, color: alert.type.color, fontWeight: FontWeight.w500),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              GestureDetector(
                onTap: () => ref.read(liveAlertsProvider.notifier).dismiss(alert.id),
                child: Icon(Icons.close, size: 16, color: alert.type.color.withOpacity(0.5)),
              ),
            ],
          ),
        ),
      )).toList(),
    );
  }
}

/// 今日任务列表
class _TodayTaskList extends StatelessWidget {
  final List<Activity> activities;
  final WidgetRef ref;
  const _TodayTaskList({required this.activities, required this.ref});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: activities.map((a) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: _TaskCard(
          activity: a,
          onToggle: () => ref.read(todayActivitiesProvider.notifier).toggleStatus(a.id),
        ),
      )).toList(),
    );
  }
}

class _TaskCard extends StatelessWidget {
  final Activity activity;
  final VoidCallback onToggle;
  const _TaskCard({required this.activity, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    final isDone = activity.status == ActivityStatus.done;
    final isOngoing = activity.status == ActivityStatus.ongoing;

    // Background tint — very subtle for Apple style
    final Color bgColor = isDone
        ? activity.type.bgColor.withOpacity(0.35)
        : isOngoing
            ? activity.type.bgColor.withOpacity(0.45)
            : AppColors.surface;

    return GestureDetector(
      onTap: onToggle,
      child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        boxShadow: isDone || isOngoing ? null : AppShadows.card,
      ),
      child: Row(
        children: [
          // Type icon
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: isDone || isOngoing
                  ? Colors.white.withOpacity(0.7)
                  : activity.type.bgColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Text(
                _typeEmoji(activity.type),
                style: const TextStyle(fontSize: 18),
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        activity.title,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: isDone ? AppColors.textMuted : AppColors.textPrimary,
                          decoration: isDone ? TextDecoration.lineThrough : null,
                          decorationColor: AppColors.textMuted,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${activity.estimatedMinutes ?? 30} min',
                      style: TextStyle(
                        fontSize: 12,
                        color: isDone ? AppColors.textPlaceholder : AppColors.textMuted,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                Row(
                  children: [
                    Icon(Icons.schedule, size: 12, color: AppColors.textPlaceholder),
                    const SizedBox(width: 3),
                    Text(
                      activity.startTime,
                      style: const TextStyle(fontSize: 11, color: AppColors.textMuted),
                    ),
                    if (activity.subtitle != null) ...[
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          activity.subtitle!,
                          style: const TextStyle(fontSize: 11, color: AppColors.textMuted),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          // Status indicator - circle checkbox style
          _StatusCircle(isDone: isDone, isOngoing: isOngoing, typeColor: activity.type.color),
        ],
      ),
      ),
    );
  }

  String _typeEmoji(ActivityType type) {
    switch (type) {
      case ActivityType.transport: return '🚃';
      case ActivityType.scenic:    return '⛩️';
      case ActivityType.food:      return '🍜';
      case ActivityType.hotel:     return '🏨';
      case ActivityType.shopping:  return '🛍️';
      case ActivityType.other:     return '📌';
    }
  }
}

class _StatusCircle extends StatelessWidget {
  final bool isDone;
  final bool isOngoing;
  final Color typeColor;
  const _StatusCircle({required this.isDone, required this.isOngoing, required this.typeColor});

  @override
  Widget build(BuildContext context) {
    if (isDone) {
      return Container(
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          color: AppColors.primary,
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.check, size: 14, color: Colors.white),
      );
    }
    if (isOngoing) {
      return Container(
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          color: const Color(0xFFFF6B6B),
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.close, size: 14, color: Colors.white),
      );
    }
    // Upcoming - empty circle
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFFD1D5DB), width: 1.5),
      ),
    );
  }
}

/// 打卡区域
class _CheckinSection extends StatelessWidget {
  final List<CheckinPoint> checkins;
  final WidgetRef ref;
  const _CheckinSection({required this.checkins, required this.ref});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 140,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: checkins.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (_, i) => _CheckinCard(
          point: checkins[i],
          onCheckin: () => ref.read(checkinPointsProvider.notifier).checkin(checkins[i].id),
        ),
      ),
    );
  }
}

class _CheckinCard extends StatelessWidget {
  final CheckinPoint point;
  final VoidCallback onCheckin;
  const _CheckinCard({required this.point, required this.onCheckin});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push(AppRoutes.checkin, extra: {
        'spotName': point.name,
        'city': '东京',
        'country': '日本',
        'imageUrl': point.imageUrl,
        'viewMode': point.checkedIn,
        'checkinTime': point.checkedAt?.toIso8601String(),
      }),
      child: Container(
        width: 110,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(
            color: point.checkedIn ? AppColors.primary : AppColors.border,
            width: point.checkedIn ? 1.5 : 0.5,
          ),
          boxShadow: point.checkedIn ? AppShadows.card : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.sm),
              child: TcNetImage(url: point.imageUrl, width: 50, height: 50),
            ),
            const SizedBox(height: 8),
            Text(
              point.name,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            if (point.checkedIn)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.check_circle, size: 12, color: AppColors.primary),
                  const SizedBox(width: 3),
                  Text(
                    point.badge ?? '已打卡',
                    style: const TextStyle(fontSize: 9, color: AppColors.primary, fontWeight: FontWeight.w500),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              )
            else
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.textPlaceholder, width: 0.5),
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
                child: const Text(
                  '打卡',
                  style: TextStyle(fontSize: 10, color: AppColors.textMuted),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
