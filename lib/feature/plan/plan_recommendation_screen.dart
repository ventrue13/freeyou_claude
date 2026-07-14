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
  bool _bookingExpanded = false;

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
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.accent),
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
          // 相关预订信息聚合（折叠）
          const SizedBox(height: 10),
          GestureDetector(
            onTap: () => setState(() => _bookingExpanded = !_bookingExpanded),
            child: Row(
              children: [
                Icon(
                  _bookingExpanded ? Icons.expand_less : Icons.expand_more,
                  size: 16,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 4),
                Text(
                    '相关预订',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.primary),
                  ),
              ],
            ),
          ),
          if (_bookingExpanded) ...[
            const SizedBox(height: 6),
            _BookingAggregation(spot: spot),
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

/// 信息聚合 - 相关预订信息
class _BookingAggregation extends StatelessWidget {
  final ScenicSpot spot;

  const _BookingAggregation({required this.spot});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 酒店
        _BookingItem(
          icon: Icons.hotel_outlined,
          title: '附近酒店',
          subtitle: '距景点 500m 内',
          price: '¥450 起',
          platform: 'Booking',
          platformColor: const Color(0xFF003580),
          onTap: () => _openDeepLink('booking'),
        ),
        const SizedBox(height: 8),
        // 机票
        _BookingItem(
          icon: Icons.flight_takeoff,
          title: '机票比价',
          subtitle: '飞往东京',
          price: '¥2,300 起',
          platform: '携程',
          platformColor: const Color(0xFF2577E3),
          onTap: () => _openDeepLink('ctrip'),
        ),
        const SizedBox(height: 8),
        // 门票
        _BookingItem(
          icon: Icons.confirmation_number_outlined,
          title: '景点门票',
          subtitle: spot.isFree ? '免费入场' : '快速通道',
          price: spot.isFree ? '免费' : '¥${spot.ticketPrice?.toInt()}',
          platform: 'Klook',
          platformColor: const Color(0xFF00AF87),
          onTap: () => _openDeepLink('klook'),
        ),
        const SizedBox(height: 8),
        // 当地体验
        _BookingItem(
          icon: Icons.tour_outlined,
          title: '当地体验',
          subtitle: '导览 / 美食 / 活动',
          price: '¥180 起',
          platform: 'GetYourGuide',
          platformColor: const Color(0xFFAA1E2C),
          onTap: () => _openDeepLink('getyourguide'),
        ),
      ],
    );
  }

  void _openDeepLink(String platform) {
    // 模拟跳转到第三方预订平台
    final platformNames = {
      'booking': 'Booking.com',
      'ctrip': '携程旅行',
      'klook': 'Klook',
      'getyourguide': 'GetYourGuide',
    };
    final name = platformNames[platform] ?? platform;
    // In production, use url_launcher to open deep links
    debugPrint('Opening deep link to $name');
  }
}

class _BookingItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String price;
  final String platform;
  final Color platformColor;
  final VoidCallback onTap;

  const _BookingItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.platform,
    required this.platformColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(
            color: AppColors.border.withOpacity(0.5),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.08),
                borderRadius: BorderRadius.circular(AppRadius.s),
              ),
              child: Icon(icon, size: 18, color: AppColors.primary),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTypography.body.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: AppTypography.caption.copyWith(
                      color: AppColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  price,
                  style: AppTypography.body.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 2),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: platformColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(AppRadius.s),
                  ),
                  child: Text(
                    platform,
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                      color: platformColor,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 8),
            Icon(
              Icons.arrow_forward_ios,
              size: 14,
              color: AppColors.textPlaceholder,
            ),
          ],
        ),
      ),
    );
  }
}
