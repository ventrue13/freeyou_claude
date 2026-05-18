import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:travel_companion/app.dart';
import 'package:travel_companion/core/theme/theme.dart';
import 'package:travel_companion/core/widgets/tc_section_header.dart';
import 'package:travel_companion/core/widgets/tc_top_bar.dart';
import 'package:travel_companion/data/repository/trip_repository.dart';
import 'widgets/footprint_map.dart';
import 'widgets/memory_cover_card.dart';
import 'widgets/photo_strip.dart';

class MemoryScreen extends ConsumerWidget {
  const MemoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final memory = ref.watch(memoryProvider);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: AppColors.gradientMemory,
            stops: [0.0, 0.5, 1.0],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              TcTopBar(
                titleText: '旅行回忆',
                showBack: false,
                backgroundColor: Colors.transparent,
                titleColor: Colors.white,
              ),
              Expanded(
                child: memory == null
                    ? const _Empty()
                    : ListView(
                        padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
                        children: [
                          // 统计概览
                          _StatsOverview(memory: memory),
                          const SizedBox(height: 20),
                          // 功能入口按钮
                          _ActionButtons(context: context),
                          const SizedBox(height: 20),
                          // 回忆封面卡片
                          MemoryCoverCard(memory: memory),
                          const SizedBox(height: 24),
                          // 相册区域
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(AppRadius.xl),
                              border: Border.all(color: Colors.white.withOpacity(0.2)),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TcSectionHeader(
                                  title: '旅行相册',
                                  action: '查看全部',
                                  onTap: () => context.push(AppRoutes.memoryTimeline),
                                  titleColor: Colors.white,
                                  actionColor: Colors.white70,
                                ),
                                const SizedBox(height: 12),
                                PhotoStrip(memory: memory),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24),
                          // 足迹地图
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(AppRadius.xl),
                              border: Border.all(color: Colors.white.withOpacity(0.2)),
                            ),
                            child: const Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TcSectionHeader(
                                  title: '旅行足迹',
                                  action: null,
                                  titleColor: Colors.white,
                                ),
                                SizedBox(height: 12),
                                FootprintMap(),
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

/// 功能入口按钮
class _ActionButtons extends StatelessWidget {
  final BuildContext context;
  const _ActionButtons({required this.context});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () => context.push(AppRoutes.memoryTimeline),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(AppRadius.lg),
                border: Border.all(color: Colors.white.withOpacity(0.3)),
              ),
              child: const Column(
                children: [
                  Icon(Icons.auto_stories_outlined, size: 24, color: Colors.white),
                  SizedBox(height: 6),
                  Text('旅行日记', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white)),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: GestureDetector(
            onTap: () => context.push(AppRoutes.memoryExpenses),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(AppRadius.lg),
                border: Border.all(color: Colors.white.withOpacity(0.3)),
              ),
              child: const Column(
                children: [
                  Icon(Icons.receipt_long_outlined, size: 24, color: Colors.white),
                  SizedBox(height: 6),
                  Text('花费复盘', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white)),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _StatsOverview extends StatelessWidget {
  final dynamic memory;
  const _StatsOverview({required this.memory});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _StatItem(value: '5', label: '天'),
          _StatDivider(),
          _StatItem(value: '12', label: '景点'),
          _StatDivider(),
          _StatItem(value: '328', label: '照片'),
          _StatDivider(),
          _StatItem(value: '4.8', label: '评分'),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;
  const _StatItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: Colors.white, letterSpacing: -0.5)),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.7), fontWeight: FontWeight.w500)),
      ],
    );
  }
}

class _StatDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 32, color: Colors.white.withOpacity(0.2));
  }
}

class _Empty extends StatelessWidget {
  const _Empty();
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), shape: BoxShape.circle),
            child: const Icon(Icons.image_outlined, size: 36, color: Colors.white),
          ),
          const SizedBox(height: 16),
          const Text('还没有旅行回忆', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white)),
          const SizedBox(height: 4),
          Text('完成第一段旅行后，回忆将出现在这里', style: TextStyle(fontSize: 13, color: Colors.white.withOpacity(0.7))),
        ],
      ),
    );
  }
}
