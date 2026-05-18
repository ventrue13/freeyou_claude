import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:travel_companion/app.dart';
import 'package:travel_companion/core/theme/theme.dart';
import 'package:travel_companion/core/widgets/gradient_background.dart';
import 'package:travel_companion/core/widgets/tc_net_image.dart';
import 'package:travel_companion/core/widgets/tc_top_bar.dart';

class _DiaryItem {
  final String title;
  final String dateRange;
  final String coverUrl;
  final int days;
  final int photos;
  final int places;
  final String walkingKm;
  final String location;
  final String emoji;

  const _DiaryItem({
    required this.title,
    required this.dateRange,
    required this.coverUrl,
    required this.days,
    required this.photos,
    required this.places,
    required this.walkingKm,
    required this.location,
    required this.emoji,
  });
}

final _mockDiaries = [
  _DiaryItem(
    title: '东京之旅',
    dateRange: '2025.03.15 - 2025.03.19',
    coverUrl: 'https://images.unsplash.com/photo-1540959733332-eab4deabeeaf?auto=format&fit=crop&w=600&q=80',
    days: 5,
    photos: 186,
    places: 12,
    walkingKm: '5.2',
    location: '东京',
    emoji: '🗼',
  ),
  _DiaryItem(
    title: '杭州西湖漫游',
    dateRange: '2025.01.20 - 2025.01.23',
    coverUrl: 'https://images.unsplash.com/photo-1599707367812-2c94ddb1ee03?auto=format&fit=crop&w=600&q=80',
    days: 4,
    photos: 92,
    places: 8,
    walkingKm: '3.8',
    location: '杭州',
    emoji: '🏯',
  ),
  _DiaryItem(
    title: '成都美食之旅',
    dateRange: '2024.11.05 - 2024.11.07',
    coverUrl: 'https://images.unsplash.com/photo-1609942072337-c3370e6c6135?auto=format&fit=crop&w=600&q=80',
    days: 3,
    photos: 50,
    places: 6,
    walkingKm: '2.1',
    location: '成都',
    emoji: '🐼',
  ),
];

class MemoryDiaryListScreen extends StatelessWidget {
  const MemoryDiaryListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GradientBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              const TcTopBar(titleText: '旅行日记'),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
                  itemCount: _mockDiaries.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 16),
                  itemBuilder: (context, index) {
                    final diary = _mockDiaries[index];
                    return _DiaryCard(diary: diary);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// MemoryCoverCard style — white card with image + overlay title, stats row below
class _DiaryCard extends StatelessWidget {
  final _DiaryItem diary;
  const _DiaryCard({required this.diary});

  @override
  Widget build(BuildContext context) {
    final int nights = diary.days - 1;
    return GestureDetector(
      onTap: () => context.push(AppRoutes.memoryTimeline),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.xl),
          boxShadow: AppShadows.card,
        ),
        padding: const EdgeInsets.all(6),
        child: Column(
          children: [
            // Image with overlay
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.lg),
              child: SizedBox(
                height: 160,
                width: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    TcNetImage(url: diary.coverUrl, fit: BoxFit.cover),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withOpacity(0.1),
                            Colors.black.withOpacity(0.4),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      top: 16,
                      left: 16,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            diary.title,
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            diary.dateRange,
                            style: const TextStyle(fontSize: 11, color: Color(0xFFEEEEEE)),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.3),
                              borderRadius: BorderRadius.circular(AppRadius.pill),
                              border: Border.all(color: Colors.white.withOpacity(0.4)),
                            ),
                            child: Text(
                              '${diary.days}天${nights}晚',
                              style: const TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.w500),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Stats row
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
              child: Row(
                children: [
                  _CardStat(value: '${diary.photos}', label: '照片'),
                  const _CardSeparator(),
                  _CardStat(value: '${diary.places}', label: '地点'),
                  const _CardSeparator(),
                  _CardStat(value: diary.walkingKm, unit: 'km', label: '步行距离'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CardStat extends StatelessWidget {
  final String value;
  final String? unit;
  final String label;
  const _CardStat({required this.value, required this.label, this.unit});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            mainAxisAlignment: MainAxisAlignment.center,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.primary)),
              if (unit != null) ...[
                const SizedBox(width: 2),
                Text(unit!, style: const TextStyle(fontSize: 12, color: AppColors.textPrimary)),
              ],
            ],
          ),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
        ],
      ),
    );
  }
}

class _CardSeparator extends StatelessWidget {
  const _CardSeparator();
  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 24, color: AppColors.border);
  }
}
