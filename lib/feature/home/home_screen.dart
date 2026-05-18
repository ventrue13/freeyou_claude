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
              const SizedBox(height: 24),
              _HeroTripCard(trip: trip),
              const SizedBox(height: 28),
              const TcSectionHeader(title: '行程阶段', action: null),
              const SizedBox(height: 14),
              _TripPhaseRow(trip: trip),
              const SizedBox(height: 28),
              TcSectionHeader(
                title: '今日待办',
                action: '查看全部',
                onTap: () {},
              ),
              const SizedBox(height: 14),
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
              Text(
                'Hi, $name',
                style: AppTypography.display,
              ),
              const SizedBox(height: 4),
              Text(
                '准备好开启旅程了吗？',
                style: AppTypography.body.copyWith(color: AppColors.textTertiary),
              ),
            ],
          ),
        ),
        Container(
          width: 44,
          height: 44,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.primaryBg,
          ),
          child: const Icon(Icons.person, size: 22, color: AppColors.primary),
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
    final daysLeft = trip.daysUntilStart(DateTime.now());
    return GestureDetector(
      onTap: () => context.go('/itinerary'),
      child: Container(
        height: 240,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.xxl),
          boxShadow: AppShadows.elevated,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.xxl),
          child: Stack(
            fit: StackFit.expand,
            children: [
              TcNetImage(url: trip.coverImageUrl ?? '', fit: BoxFit.cover),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withOpacity(0.0),
                      Colors.black.withOpacity(0.12),
                      Colors.black.withOpacity(0.6),
                    ],
                    stops: const [0.0, 0.45, 1.0],
                  ),
                ),
              ),
              // Countdown badge
              Positioned(
                top: 16,
                left: 16,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                    boxShadow: AppShadows.card,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.flight_takeoff, size: 14, color: AppColors.primary),
                      const SizedBox(width: 6),
                      Text(
                        daysLeft > 0 ? '距出发 $daysLeft 天' : daysLeft == 0 ? '今天出发！' : '旅行中 Day ${-daysLeft + 1}',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.primary),
                      ),
                    ],
                  ),
                ),
              ),
              // Weather
              Positioned(
                top: 16,
                right: 16,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.25),
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.wb_sunny_outlined, size: 14, color: Colors.white),
                      const SizedBox(width: 4),
                      Text(
                        '${trip.temperatureC?.toInt() ?? 22}°',
                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
              // Bottom info
              Positioned(
                left: 20,
                right: 20,
                bottom: 20,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      trip.destination,
                      style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w700, color: Colors.white, letterSpacing: -0.5),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      trip.dateRangeLabel,
                      style: TextStyle(fontSize: 13, color: Colors.white.withOpacity(0.85)),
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

class _TripPhaseRow extends StatelessWidget {
  final Trip trip;
  const _TripPhaseRow({required this.trip});

  @override
  Widget build(BuildContext context) {
    final phases = [
      _PhaseData('准备', Icons.checklist_outlined, trip.stage == TripStage.planning, 2),
      _PhaseData('出发', Icons.flight_takeoff_outlined, trip.stage == TripStage.traveling, 1),
      _PhaseData('回忆', Icons.auto_awesome_outlined, trip.stage == TripStage.finished, 3),
    ];

    return Row(
      children: phases.asMap().entries.map((e) {
        final i = e.key;
        final p = e.value;
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(right: i < phases.length - 1 ? 10 : 0),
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
  final bool active;
  final int count;
  _PhaseData(this.label, this.icon, this.active, this.count);
}

class _PhaseCard extends StatelessWidget {
  final _PhaseData data;
  const _PhaseCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18),
      decoration: BoxDecoration(
        color: data.active ? AppColors.primary : AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        boxShadow: AppShadows.card,
      ),
      child: Column(
        children: [
          Icon(
            data.icon,
            size: 22,
            color: data.active ? Colors.white : AppColors.textTertiary,
          ),
          const SizedBox(height: 8),
          Text(
            data.label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: data.active ? Colors.white : AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${data.count}个行程',
            style: TextStyle(
              fontSize: 11,
              color: data.active ? Colors.white.withOpacity(0.75) : AppColors.textMuted,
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
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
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
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: task.category.iconColor.withOpacity(0.08),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(task.category.icon, size: 18, color: task.category.iconColor),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: task.done ? AppColors.textMuted : AppColors.textPrimary,
                      decoration: task.done ? TextDecoration.lineThrough : null,
                      decorationColor: AppColors.textPlaceholder,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    task.dueLabel,
                    style: const TextStyle(fontSize: 12, color: AppColors.textTertiary),
                  ),
                ],
              ),
            ),
            Icon(
              task.done ? Icons.check_circle_rounded : Icons.circle_outlined,
              size: 22,
              color: task.done ? AppColors.success : AppColors.textPlaceholder,
            ),
          ],
        ),
      ),
    );
  }
}
