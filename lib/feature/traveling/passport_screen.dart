import 'package:flutter/material.dart';
import 'package:travel_companion/core/model/passport_stamp.dart';
import 'package:travel_companion/core/theme/theme.dart';
import 'package:travel_companion/core/widgets/gradient_background.dart';
import 'package:travel_companion/core/widgets/tc_net_image.dart';
import 'package:travel_companion/core/widgets/tc_top_bar.dart';
import 'package:travel_companion/data/mock/mock_passport_data.dart';

/// 赛博护照页面
/// 数字旅行纪念册，展示打卡记录和成就徽章
class PassportScreen extends StatefulWidget {
  const PassportScreen({super.key});

  @override
  State<PassportScreen> createState() => _PassportScreenState();
}

class _PassportScreenState extends State<PassportScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final stats = MockPassportData.stats;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GradientBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              const TcTopBar(titleText: '旅伴护照'),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
                  children: [
                    // 护照封面卡片
                    _PassportCover(stats: stats),
                    const SizedBox(height: 24),
                    // 国家旗帜
                    if (stats.visitedCountries.isNotEmpty) ...[
                      _CountryFlags(countries: stats.visitedCountries),
                      const SizedBox(height: 24),
                    ],
                    // Tab 切换
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                      ),
                      child: TabBar(
                        controller: _tabController,
                        indicator: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: AppColors.gradientPrimary,
                          ),
                          borderRadius: BorderRadius.circular(AppRadius.pill),
                        ),
                        indicatorSize: TabBarIndicatorSize.tab,
                        labelColor: Colors.white,
                        unselectedLabelColor: AppColors.textSecondary,
                        labelStyle: AppTypography.bodySmall.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                        unselectedLabelStyle: AppTypography.bodySmall.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                        dividerColor: Colors.transparent,
                        tabs: [
                          Tab(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.local_post_office_outlined, size: 16),
                                const SizedBox(width: 6),
                                Text('印章 (${stats.totalStamps})'),
                              ],
                            ),
                          ),
                          Tab(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.military_tech_outlined, size: 16),
                                const SizedBox(width: 6),
                                Text('徽章 (${stats.totalBadges})'),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Tab 内容
                    SizedBox(
                      height: 400,
                      child: TabBarView(
                        controller: _tabController,
                        children: [
                          _StampsList(stamps: MockPassportData.stamps),
                          _BadgesGrid(badges: MockPassportData.badges),
                        ],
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

// ==================== 护照封面 ====================

class _PassportCover extends StatelessWidget {
  final PassportStats stats;

  const _PassportCover({required this.stats});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF1E3A5F),
            Color(0xFF2D5A87),
            Color(0xFF3D7AB5),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppRadius.xl),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2D5A87).withOpacity(0.4),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          // 护照标题栏
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(AppRadius.md),
                    ),
                    child: const Icon(
                      Icons.flight_takeoff,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        '旅伴护照',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        'TRAVEL COMPANION',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: Colors.white.withOpacity(0.5),
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.2),
                    width: 0.5,
                  ),
                ),
                child: Text(
                  MockPassportData.passportNumber,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Colors.white.withOpacity(0.8),
                    fontFamily: 'monospace',
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          // 持有人信息
          Row(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                borderRadius: BorderRadius.circular(AppRadius.lg),
                border: Border.all(
                  color: Colors.white.withOpacity(0.2),
                  width: 2,
                ),
              ),
              child: const Icon(
                Icons.person,
                  size: 32,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      MockPassportData.holderName,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '签发日期: 2026.01.01',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white.withOpacity(0.6),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          // 统计数据
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.08),
            borderRadius: BorderRadius.circular(AppRadius.lg),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _StatItem(
                  value: '${stats.totalCountries}',
                  label: '国家',
                  icon: Icons.public,
                ),
                _StatItem(
                  value: '${stats.totalCities}',
                  label: '城市',
                  icon: Icons.location_city,
                ),
                _StatItem(
                  value: '${stats.totalStamps}',
                  label: '印章',
                  icon: Icons.local_post_office,
                ),
                _StatItem(
                  value: '${stats.totalBadges}',
                  label: '徽章',
                  icon: Icons.military_tech,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;

  const _StatItem({
    required this.value,
    required this.label,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 18, color: Colors.white.withOpacity(0.6)),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: Colors.white.withOpacity(0.6),
          ),
        ),
      ],
    );
  }
}

// ==================== 国家旗帜 ====================

class _CountryFlags extends StatelessWidget {
  final List<String> countries;

  const _CountryFlags({required this.countries});

  String _getCountryEmoji(String country) {
    final map = {
      '日本': '🇯🇵',
      '法国': '🇫🇷',
      '泰国': '🇹🇭',
      '美国': '🇺🇸',
      '英国': '🇬🇧',
      '韩国': '🇰🇷',
      '新加坡': '🇸🇬',
      '意大利': '🇮🇹',
      '希腊': '🇬🇷',
      '澳大利亚': '🇦🇺',
      '印度尼西亚': '🇮🇩',
      '马来西亚': '🇲🇾',
    };
    return map[country] ?? '🌍';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '已到访国家',
          style: AppTypography.h3,
        ),
        const SizedBox(height: 12),
        Row(
          children: countries.map((country) {
            return Container(
              margin: const EdgeInsets.only(right: 10),
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppRadius.md),
                boxShadow: AppShadows.card,
              ),
              child: Center(
                child: Text(
                  _getCountryEmoji(country),
                  style: const TextStyle(fontSize: 24),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

// ==================== 印章列表 ====================

class _StampsList extends StatelessWidget {
  final List<PassportStamp> stamps;

  const _StampsList({required this.stamps});

  String _formatDate(DateTime date) {
    return '${date.month}月${date.day}日 ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: stamps.length,
      itemBuilder: (context, index) {
        final stamp = stamps[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _StampCard(stamp: stamp, formatDate: _formatDate),
        );
      },
    );
  }
}

class _StampCard extends StatelessWidget {
  final PassportStamp stamp;
  final String Function(DateTime) formatDate;

  const _StampCard({
    required this.stamp,
    required this.formatDate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        boxShadow: AppShadows.card,
        border: Border.all(
          color: AppColors.border.withOpacity(0.5),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          // 印章图标
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.primary.withOpacity(0.15),
                  AppColors.accent.withOpacity(0.1),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(
                color: AppColors.primary.withOpacity(0.2),
                width: 1.5,
              ),
            ),
            child: const Center(
              child: Icon(
                Icons.location_on,
                size: 24,
                color: AppColors.primary,
              ),
            ),
          ),
          const SizedBox(width: 14),
          // 信息
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  stamp.spotName,
                  style: AppTypography.body.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  '${stamp.city} · ${stamp.country}',
                  style: AppTypography.caption.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      Icons.access_time,
                      size: 12,
                      color: AppColors.textMuted,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      formatDate(stamp.checkInTime),
                      style: AppTypography.caption.copyWith(
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
                if (stamp.note != null) ...[
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primaryBg,
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                    ),
                    child: Text(
                      '"${stamp.note}"',
                      style: AppTypography.caption.copyWith(
                        color: AppColors.primary,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          // 照片缩略图
          if (stamp.photoUrl != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.sm),
              child: TcNetImage(
                url: stamp.photoUrl!,
                width: 56,
                height: 56,
                fit: BoxFit.cover,
              ),
            ),
        ],
      ),
    );
  }
}

// ==================== 徽章网格 ====================

class _BadgesGrid extends StatelessWidget {
  final List<AchievementBadge> badges;

  const _BadgesGrid({required this.badges});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.zero,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.85,
      ),
      itemCount: badges.length,
      itemBuilder: (context, index) {
        final badge = badges[index];
        return _BadgeCard(badge: badge);
      },
    );
  }
}

class _BadgeCard extends StatelessWidget {
  final AchievementBadge badge;

  const _BadgeCard({required this.badge});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: badge.unlocked ? AppColors.surface : AppColors.surface.withOpacity(0.5),
        borderRadius: BorderRadius.circular(AppRadius.l),
        boxShadow: badge.unlocked ? AppShadows.card : null,
        border: Border.all(
          color: badge.unlocked
              ? AppColors.primary.withOpacity(0.15)
              : AppColors.border.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // 徽章图标
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              gradient: badge.unlocked
                  ? const LinearGradient(
                      colors: [
                        Color(0xFFFFD700),
                        Color(0xFFFFA500),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    )
                  : LinearGradient(
                      colors: [
                        AppColors.textPlaceholder.withOpacity(0.2),
                        AppColors.textPlaceholder.withOpacity(0.1),
                      ],
                    ),
              borderRadius: BorderRadius.circular(AppRadius.md),
              boxShadow: badge.unlocked
                  ? [
                      BoxShadow(
                        color: const Color(0xFFFFA500).withOpacity(0.3),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ]
                  : null,
            ),
            child: Center(
              child: Text(
                badge.icon,
                style: const TextStyle(fontSize: 28),
              ),
            ),
          ),
          const SizedBox(height: 12),
          // 名称
          Text(
            badge.name,
            style: AppTypography.body.copyWith(
              fontWeight: FontWeight.w700,
              color: badge.unlocked
                  ? AppColors.textPrimary
                  : AppColors.textPlaceholder,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          // 描述
          Text(
            badge.description,
            style: AppTypography.caption.copyWith(
              color: badge.unlocked
                  ? AppColors.textSecondary
                  : AppColors.textPlaceholder,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 10),
          // 进度条
          if (!badge.unlocked)
            Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: badge.progressPercent,
                    backgroundColor: AppColors.primaryBg,
                    valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                    minHeight: 6,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${badge.progress}/${badge.target}',
                  style: AppTypography.caption.copyWith(
                    color: AppColors.textMuted,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            )
          else
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
              decoration: BoxDecoration(
                color: const Color(0xFFFFD700).withOpacity(0.15),
                borderRadius: BorderRadius.circular(AppRadius.pill),
              ),
              child: const Text(
                '已解锁',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFFB8860B),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
