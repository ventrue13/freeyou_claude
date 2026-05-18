import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:travel_companion/core/model/task.dart';
import 'package:travel_companion/core/model/trip.dart';
import 'package:travel_companion/core/theme/theme.dart';
import 'package:travel_companion/core/widgets/gradient_background.dart';
import 'package:travel_companion/core/widgets/tc_card.dart';
import 'package:travel_companion/core/widgets/tc_net_image.dart';
import 'package:travel_companion/core/widgets/tc_section_header.dart';
import 'package:travel_companion/data/repository/trip_repository.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trip = ref.watch(activeTripProvider);
    final tasks = ref.watch(tasksProvider);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GradientBackground(
        child: SafeArea(
          bottom: false,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
            children: [
              const _Greeting(name: 'Emma'),
              const SizedBox(height: 20),
              _HeroTripCard(trip: trip),
              const SizedBox(height: 16),
              _CountdownCard(trip: trip),
              const SizedBox(height: 32),
              const TcSectionHeader(title: '行程阶段', action: null),
              const SizedBox(height: 12),
              _TripPhaseRow(trip: trip),
              const SizedBox(height: 32),
              TcSectionHeader(
                title: '今日待办',
                action: '查看全部',
                onTap: () {},
              ),
              const SizedBox(height: 12),
              _TodayTasksCard(tasks: tasks),
            ],
          ),
        ),
      ),
    );
  }
}

class _Greeting extends StatelessWidget {
  final String name;
  const _Greeting({required this.name});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Hi, $name',
                    style: AppTypography.display.copyWith(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text('✨', style: TextStyle(fontSize: 22)),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                '准备好开启旅程了吗？',
                style: AppTypography.body.copyWith(color: AppColors.textMuted),
              ),
            ],
          ),
        ),
        // 头像
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              colors: AppColors.gradientPrimary,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.3),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: const Icon(Icons.person, size: 22, color: Colors.white),
        ),
      ],
    );
  }
}

class _HeroTripCard extends StatelessWidget {
  final Trip trip;
  const _HeroTripCard({required this.trip});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.go('/itinerary'),
      child: Container(
        height: 220,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.xxl),
          boxShadow: AppShadows.elevated,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.xxl),
          child: Stack(
            fit: StackFit.expand,
            children: [
              TcNetImage(
                url: trip.coverImageUrl ?? '',
                fit: BoxFit.cover,
              ),
              // 渐变遮罩 — 底部加深
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.15),
                      Colors.black.withOpacity(0.65),
                    ],
                    stops: const [0.3, 0.6, 1.0],
                  ),
                ),
              ),
              // 顶部天气标签
              Positioned(
                top: 16,
                right: 16,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                    border: Border.all(color: Colors.white.withOpacity(0.3)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.wb_sunny_outlined, size: 14, color: Colors.white),
                      const SizedBox(width: 4),
                      Text(
                        '${trip.temperatureC?.toInt() ?? 22}°',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // 底部信息
              Positioned(
                left: 20,
                right: 20,
                bottom: 20,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      trip.destination,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      trip.dateRangeLabel,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.white.withOpacity(0.85),
                        fontWeight: FontWeight.w500,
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

class _CountdownCard extends StatelessWidget {
  final Trip trip;
  const _CountdownCard({required this.trip});

  @override
  Widget build(BuildContext context) {
    return TcCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          // 倒计时数字 — 大号突出
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: AppColors.gradientPrimary),
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Center(
              child: Text(
                '${trip.daysUntilStart(DateTime.now())}',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '距离出发',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${trip.destination} · ${trip.days.length}天行程',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.primaryBg,
              borderRadius: BorderRadius.circular(AppRadius.sm),
            ),
            child: const Icon(Icons.map_outlined, size: 18, color: AppColors.primary),
          ),
        ],
      ),
    );
  }
}

class _TripPhaseRow extends StatelessWidget {
  final Trip trip;
  const _TripPhaseRow({required this.trip});

  @override
  Widget build(BuildContext context) {
    final phases = [
      _PhaseData('准备', Icons.checklist_outlined, AppColors.gradientOcean, trip.stage == TripStage.planning),
      _PhaseData('出发', Icons.flight_takeoff_outlined, AppColors.gradientPrimary, trip.stage == TripStage.traveling),
      _PhaseData('回忆', Icons.auto_awesome_outlined, AppColors.gradientSunset, trip.stage == TripStage.finished),
    ];

    return Row(
      children: phases.map((p) {
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              right: p == phases.last ? 0 : 10,
            ),
            child: _PhaseCard(data: p),
          ),
        );
      }).toList(),
    );
  }
}

class _PhaseData {
  final String label;
  final IconData icon;
  final List<Color> gradient;
  final bool active;
  _PhaseData(this.label, this.icon, this.gradient, this.active);
}

class _PhaseCard extends StatelessWidget {
  final _PhaseData data;
  const _PhaseCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: data.active ? null : AppColors.surface,
        gradient: data.active
            ? LinearGradient(
                colors: data.gradient,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : null,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: data.active ? null : Border.all(color: AppColors.border, width: 0.5),
        boxShadow: data.active ? AppShadows.card : null,
      ),
      child: Column(
        children: [
          Icon(
            data.icon,
            size: 22,
            color: data.active ? Colors.white : AppColors.textMuted,
          ),
          const SizedBox(height: 6),
          Text(
            data.label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: data.active ? Colors.white : AppColors.textTertiary,
            ),
          ),
        ],
      ),
    );
  }
}

class _TodayTasksCard extends ConsumerWidget {
  final List<TripTask> tasks;
  const _TodayTasksCard({required this.tasks});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return TcCard(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        children: tasks.map((task) {
          return _TaskRow(task: task, onToggle: () {
            ref.read(tasksProvider.notifier).toggle(task.id);
          });
        }).toList(),
      ),
    );
  }
}

class _TaskRow extends StatelessWidget {
  final TripTask task;
  final VoidCallback onToggle;
  const _TaskRow({required this.task, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onToggle,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: task.category.iconColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              child: Icon(
                task.category.icon,
                size: 18,
                color: task.category.iconColor,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textSecondary,
                      decoration: task.done ? TextDecoration.lineThrough : null,
                      decorationColor: AppColors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    task.dueLabel,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              task.done
                  ? Icons.check_circle_rounded
                  : Icons.circle_outlined,
              size: 22,
              color: task.done ? AppColors.primary : AppColors.textPlaceholder,
            ),
          ],
        ),
      ),
    );
  }
}
