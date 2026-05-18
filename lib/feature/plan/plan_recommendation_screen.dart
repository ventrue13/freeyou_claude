import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:travel_companion/core/model/scenic_spot.dart';
import 'package:travel_companion/core/theme/theme.dart';
import 'package:travel_companion/core/widgets/gradient_background.dart';
import 'package:travel_companion/core/widgets/tc_card.dart';
import 'package:travel_companion/core/widgets/tc_net_image.dart';
import 'package:travel_companion/core/widgets/tc_top_bar.dart';
import 'package:travel_companion/data/repository/plan_repository.dart';

class PlanRecommendationScreen extends ConsumerStatefulWidget {
  const PlanRecommendationScreen({super.key});

  @override
  ConsumerState<PlanRecommendationScreen> createState() => _PlanRecommendationScreenState();
}

class _PlanRecommendationScreenState extends ConsumerState<PlanRecommendationScreen> {
  String _filter = '全部';
  final _filters = ['全部', '文化', '拍照', '购物', '自然', '地标'];

  @override
  Widget build(BuildContext context) {
    final spots = ref.watch(scenicSpotsProvider);
    final filtered = _filter == '全部'
        ? spots
        : spots.where((s) => s.tags.contains(_filter)).toList();

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GradientBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              const TcTopBar(titleText: '景点推荐'),
              // 筛选条
              SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: _filters.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (_, i) {
                    final f = _filters[i];
                    final active = f == _filter;
                    return GestureDetector(
                      onTap: () => setState(() => _filter = f),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          gradient: active ? const LinearGradient(colors: AppColors.gradientPrimary) : null,
                          color: active ? null : AppColors.surface,
                          borderRadius: BorderRadius.circular(AppRadius.pill),
                          border: active ? null : Border.all(color: AppColors.border, width: 0.5),
                        ),
                        child: Text(
                          f,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: active ? Colors.white : AppColors.textSecondary,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
                  itemCount: filtered.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (_, i) => _ScenicSpotCard(spot: filtered[i]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ScenicSpotCard extends StatefulWidget {
  final ScenicSpot spot;
  const _ScenicSpotCard({required this.spot});

  @override
  State<_ScenicSpotCard> createState() => _ScenicSpotCardState();
}

class _ScenicSpotCardState extends State<_ScenicSpotCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final spot = widget.spot;
    return TcCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 头部：图片 + 基本信息
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.md),
                child: TcNetImage(url: spot.imageUrl, width: 80, height: 80),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      spot.name,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: spot.tags.map((t) => Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.primaryBg,
                          borderRadius: BorderRadius.circular(AppRadius.pill),
                        ),
                        child: Text(t, style: const TextStyle(fontSize: 10, color: AppColors.primary, fontWeight: FontWeight.w500)),
                      )).toList(),
                    ),
                    const SizedBox(height: 8),
                    // 信息行
                    Row(
                      children: [
                        _InfoChip(Icons.access_time, '${spot.recommendedMinutes}分钟'),
                        const SizedBox(width: 12),
                        _InfoChip(Icons.confirmation_number_outlined, spot.isFree ? '免费' : '¥${spot.ticketPrice?.toInt()}'),
                        if (spot.reservationRequired) ...[
                          const SizedBox(width: 12),
                          _InfoChip(Icons.event_available, '需预约', highlight: true),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          // 最佳拍照点
          if (spot.bestPhotoSpot != null) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF7ED),
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              child: Row(
                children: [
                  const Icon(Icons.camera_alt_outlined, size: 16, color: Color(0xFFF97316)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '📸 ${spot.bestPhotoSpot}',
                      style: const TextStyle(fontSize: 12, color: Color(0xFFEA580C), fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ),
            ),
          ],
          // 天气注意事项
          if (spot.weatherNote != null) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.wb_cloudy_outlined, size: 14, color: AppColors.textMuted),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    spot.weatherNote!,
                    style: const TextStyle(fontSize: 11, color: AppColors.textMuted),
                  ),
                ),
              ],
            ),
          ],
          // 避坑指南（折叠）
          if (spot.pitfallGuide != null) ...[
            const SizedBox(height: 10),
            GestureDetector(
              onTap: () => setState(() => _expanded = !_expanded),
              child: Row(
                children: [
                  Icon(
                    _expanded ? Icons.expand_less : Icons.expand_more,
                    size: 16,
                    color: AppColors.accent,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '避坑指南',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.accent),
                  ),
                ],
              ),
            ),
            if (_expanded) ...[
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.accentLight,
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                ),
                child: Text(
                  spot.pitfallGuide!,
                  style: const TextStyle(fontSize: 12, color: AppColors.textSecondary, height: 1.5),
                ),
              ),
            ],
          ],
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String text;
  final bool highlight;
  const _InfoChip(this.icon, this.text, {this.highlight = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 12, color: highlight ? AppColors.accent : AppColors.textMuted),
        const SizedBox(width: 3),
        Text(
          text,
          style: TextStyle(
            fontSize: 11,
            color: highlight ? AppColors.accent : AppColors.textMuted,
            fontWeight: highlight ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
