import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:travel_companion/core/model/memory_timeline_entry.dart';
import 'package:travel_companion/core/theme/theme.dart';
import 'package:travel_companion/core/widgets/gradient_background.dart';
import 'package:travel_companion/core/widgets/tc_card.dart';
import 'package:travel_companion/core/widgets/tc_net_image.dart';
import 'package:travel_companion/core/widgets/tc_top_bar.dart';
import 'package:travel_companion/data/repository/memory_detail_repository.dart';

class MemoryTimelineScreen extends ConsumerWidget {
  const MemoryTimelineScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entries = ref.watch(memoryTimelineProvider);
    final trajectory = ref.watch(mapTrajectoryProvider);

    // 按天分组
    final grouped = <int, List<MemoryTimelineEntry>>{};
    for (final e in entries) {
      final day = e.timestamp.day - entries.first.timestamp.day + 1;
      grouped.putIfAbsent(day, () => []).add(e);
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GradientBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              const TcTopBar(titleText: '旅行日记'),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
                  children: [
                    // 地图轨迹
                    _MapTrajectoryCard(points: trajectory),
                    const SizedBox(height: 20),
                    // Timeline
                    ...grouped.entries.map((entry) => _DaySection(
                      dayNumber: entry.key,
                      entries: entry.value,
                    )),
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

/// 地图轨迹卡片
class _MapTrajectoryCard extends StatelessWidget {
  final List<({double lat, double lng})> points;
  const _MapTrajectoryCard({required this.points});

  @override
  Widget build(BuildContext context) {
    return TcCard(
      padding: EdgeInsets.zero,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.xl),
        child: SizedBox(
          height: 160,
          child: CustomPaint(
            painter: _TrajectoryPainter(points: points),
            size: Size.infinite,
          ),
        ),
      ),
    );
  }
}

class _TrajectoryPainter extends CustomPainter {
  final List<({double lat, double lng})> points;
  _TrajectoryPainter({required this.points});

  @override
  void paint(Canvas canvas, Size size) {
    if (points.isEmpty) return;

    // 背景
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Paint()..color = const Color(0xFFF0F0F5),
    );

    // 网格
    final gridPaint = Paint()..color = Colors.white..strokeWidth = 0.5;
    for (double x = 0; x < size.width; x += 30) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y < size.height; y += 30) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    // 归一化坐标
    final lats = points.map((p) => p.lat).toList();
    final lngs = points.map((p) => p.lng).toList();
    final minLat = lats.reduce((a, b) => a < b ? a : b);
    final maxLat = lats.reduce((a, b) => a > b ? a : b);
    final minLng = lngs.reduce((a, b) => a < b ? a : b);
    final maxLng = lngs.reduce((a, b) => a > b ? a : b);

    final padding = 24.0;
    final w = size.width - padding * 2;
    final h = size.height - padding * 2;

    List<Offset> offsets = points.map((p) {
      final x = padding + (maxLng == minLng ? w / 2 : (p.lng - minLng) / (maxLng - minLng) * w);
      final y = padding + (maxLat == minLat ? h / 2 : (1 - (p.lat - minLat) / (maxLat - minLat)) * h);
      return Offset(x, y);
    }).toList();

    // 路径
    if (offsets.length > 1) {
      final path = Path()..moveTo(offsets.first.dx, offsets.first.dy);
      for (int i = 1; i < offsets.length; i++) {
        path.lineTo(offsets[i].dx, offsets[i].dy);
      }
      canvas.drawPath(path, Paint()
        ..color = AppColors.primary
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round);
    }

    // 节点
    for (int i = 0; i < offsets.length; i++) {
      canvas.drawCircle(offsets[i], 5, Paint()..color = Colors.white);
      canvas.drawCircle(offsets[i], 3.5, Paint()..color = i == 0 ? AppColors.accent : AppColors.primary);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// 某一天的 Timeline 区域
class _DaySection extends StatelessWidget {
  final int dayNumber;
  final List<MemoryTimelineEntry> entries;
  const _DaySection({required this.dayNumber, required this.entries});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: AppColors.gradientPrimary),
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
                child: Text('Day $dayNumber', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.white)),
              ),
              const SizedBox(width: 8),
              Expanded(child: Container(height: 1, color: AppColors.border)),
            ],
          ),
        ),
        ...entries.map((e) => _TimelineEntryCard(entry: e)),
      ],
    );
  }
}

/// Timeline 条目卡片
class _TimelineEntryCard extends StatelessWidget {
  final MemoryTimelineEntry entry;
  const _TimelineEntryCard({required this.entry});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 时间线
          Column(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: _typeColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(_typeIcon, size: 14, color: _typeColor),
              ),
              Container(width: 2, height: 40, color: AppColors.border),
            ],
          ),
          const SizedBox(width: 12),
          // 内容
          Expanded(
            child: TcCard(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(entry.title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                      ),
                      Text(
                        '${entry.timestamp.hour.toString().padLeft(2, '0')}:${entry.timestamp.minute.toString().padLeft(2, '0')}',
                        style: const TextStyle(fontSize: 11, color: AppColors.textMuted),
                      ),
                    ],
                  ),
                  if (entry.description != null) ...[
                    const SizedBox(height: 4),
                    Text(entry.description!, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary, height: 1.4)),
                  ],
                  if (entry.imageUrl != null) ...[
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      child: TcNetImage(url: entry.imageUrl!, height: 120, fit: BoxFit.cover),
                    ),
                  ],
                  if (entry.amount != null) ...[
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppColors.accentLight,
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                      ),
                      child: Text(
                        '¥${entry.amount!.toInt()}',
                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.accent),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color get _typeColor {
    switch (entry.type) {
      case TimelineEntryType.photo: return const Color(0xFF3B82F6);
      case TimelineEntryType.activity: return const Color(0xFF10B981);
      case TimelineEntryType.expense: return AppColors.accent;
      case TimelineEntryType.note: return const Color(0xFFA855F7);
    }
  }

  IconData get _typeIcon {
    switch (entry.type) {
      case TimelineEntryType.photo: return Icons.camera_alt_outlined;
      case TimelineEntryType.activity: return Icons.directions_walk;
      case TimelineEntryType.expense: return Icons.receipt_outlined;
      case TimelineEntryType.note: return Icons.edit_note;
    }
  }
}
