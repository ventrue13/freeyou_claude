import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../app.dart';
import '../../../core/model/activity.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/tc_card.dart';
import '../../../core/widgets/tc_net_image.dart';

/// 当前/下一个目的地卡片
class CurrentDestinationCard extends StatelessWidget {
  final Activity activity;
  const CurrentDestinationCard({super.key, required this.activity});

  @override
  Widget build(BuildContext context) {
    return TcCard(
      padding: const EdgeInsets.all(16),
      onTap: () => context.push(
        AppRoutes.scenicPlayer,
        extra: {
          'title': activity.title,
          'enTitle': activity.subtitle ?? '',
          'imageUrl': activity.imageUrl ?? '',
        },
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: AppColors.gradientPrimary,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.25),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Icon(
              Icons.location_on,
              size: 20,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  activity.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${activity.startTime} - ${activity.endTime ?? "..."}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          if (activity.imageUrl != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.sm),
              child: TcNetImage(
                url: activity.imageUrl!,
                width: 64,
                height: 48,
              ),
            ),
        ],
      ),
    );
  }
}
