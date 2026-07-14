import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/model/activity.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/tc_card.dart';
import '../../../data/repository/trip_repository.dart';

/// 今日行程进度列表（已完成/进行中/待进行）
class TodayProgressList extends StatelessWidget {
  final List<Activity> activities;
  final WidgetRef ref;
  const TodayProgressList({super.key, required this.activities, required this.ref});

  @override
  Widget build(BuildContext context) {
    return TcCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        children: [
          for (var i = 0; i < activities.length; i++) ...[
            _Row(
              activity: activities[i],
              onToggle: () => ref.read(todayActivitiesProvider.notifier).toggleStatus(activities[i].id),
            ),
            if (i < activities.length - 1)
              const Divider(
                color: AppColors.border,
                height: 1,
              ),
          ],
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  final Activity activity;
  final VoidCallback onToggle;
  const _Row({required this.activity, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    final IconData icon;
    final Color color;
    final String label;

    switch (activity.status) {
      case ActivityStatus.done:
        icon = Icons.check_circle;
        color = AppColors.primary;
        label = '已完成';
        break;
      case ActivityStatus.ongoing:
        icon = Icons.play_circle_fill;
        color = AppColors.accent;
        label = '进行中';
        break;
      case ActivityStatus.upcoming:
        icon = Icons.circle_outlined;
        color = AppColors.textPlaceholder;
        label = '待进行';
        break;
    }

    return GestureDetector(
      onTap: onToggle,
      child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(fontSize: 12, color: color, fontWeight: FontWeight.w500),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              activity.title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: activity.status == ActivityStatus.ongoing
                    ? FontWeight.w600
                    : FontWeight.w500,
                color: activity.status == ActivityStatus.done
                    ? AppColors.textMuted
                    : AppColors.textPrimary,
              ),
            ),
          ),
          Text(
            activity.endTime != null
                ? '${activity.startTime} - ${activity.endTime}'
                : activity.startTime,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textMuted,
            ),
          ),
        ],
      ),
      ),
    );
  }
}
