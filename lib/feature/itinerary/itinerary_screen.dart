import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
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

class ItineraryScreen extends ConsumerWidget {
  const ItineraryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trip = ref.watch(activeTripProvider);
    final alerts = ref.watch(liveAlertsProvider);
    final checkins = ref.watch(checkinPointsProvider);
    final completion = ref.watch(todayTaskCompletionProvider);
    final activities = trip.days.isEmpty ? <Activity>[] : trip.days.first.activities;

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
                trailing: const Icon(Icons.map_outlined, size: 20, color: AppColors.textPrimary),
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
                    TcSectionHeader(title: '今日任务', action: '${completion.done}/${completion.total}', onTap: null),
                    const SizedBox(height: 12),
                    _TodayTaskList(activities: activities),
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
      padding: const EdgeInsets.all(20),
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
  const _TodayTaskList({required this.activities});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: activities.map((a) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: _TaskCard(activity: a),
      )).toList(),
    );
  }
}

class _TaskCard extends StatelessWidget {
  final Activity activity;
  const _TaskCard({required this.activity});

  @override
  Widget build(BuildContext context) {
    final isDone = activity.status == ActivityStatus.done;
    final isOngoing = activity.status == ActivityStatus.ongoing;

    return TcCard(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          // 状态指示
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              gradient: isOngoing ? const LinearGradient(colors: AppColors.gradientPrimary) : null,
              color: isDone ? AppColors.primary : (isOngoing ? null : AppColors.textPlaceholder),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          // 内容
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  activity.title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: isDone ? AppColors.textMuted : AppColors.textPrimary,
                    decoration: isDone ? TextDecoration.lineThrough : null,
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Text(
                      activity.startTime,
                      style: const TextStyle(fontSize: 11, color: AppColors.textMuted),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                      decoration: BoxDecoration(
                        color: activity.type.bgColor,
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                      ),
                      child: Text(
                        activity.type.label,
                        style: TextStyle(fontSize: 10, color: activity.type.textColor, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // 状态标签
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: isDone
                  ? AppColors.primaryBg
                  : isOngoing
                      ? AppColors.accentLight
                      : AppColors.surface,
              borderRadius: BorderRadius.circular(AppRadius.pill),
            ),
            child: Text(
              isDone ? '已完成' : isOngoing ? '进行中' : '待办',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: isDone ? AppColors.primary : isOngoing ? AppColors.accent : AppColors.textMuted,
              ),
            ),
          ),
        ],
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
      onTap: point.checkedIn ? null : onCheckin,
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
