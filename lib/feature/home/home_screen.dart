import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:travel_companion/app.dart';
import 'package:travel_companion/core/model/task.dart';
import 'package:travel_companion/core/model/trip.dart';
import 'package:travel_companion/core/theme/theme.dart';
import 'package:travel_companion/core/widgets/gradient_background.dart';
import 'package:travel_companion/core/widgets/tc_card.dart';
import 'package:travel_companion/core/widgets/tc_net_image.dart';
import 'package:travel_companion/core/widgets/tc_section_header.dart';
import 'package:travel_companion/core/widgets/tc_top_bar.dart';
import 'package:travel_companion/data/mock/mock_explore_data.dart';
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
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
            children: [
              TcTopBar(
                titleText: '我的行程',
                showBack: false,
                trailing: GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('暂无新消息'),
                        backgroundColor: AppColors.primary,
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppRadius.lg),
                        ),
                      ),
                    );
                  },
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      boxShadow: AppShadows.card,
                    ),
                    child: const Icon(
                      Icons.notifications_outlined,
                      size: 20,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 4),
              _Greeting(
                name: 'Emma',
                onAvatarTap: () => context.go(AppRoutes.profile),
              ),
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
                onTap: () => context.push(AppRoutes.planChecklist),
              ),
              const SizedBox(height: 14),
              _TodayTasksCard(tasks: tasks),
              const SizedBox(height: 32),
              const _ExploreNewHorizons(),
            ],
          ),
        ),
      ),
    );
  }
}

class _Greeting extends StatelessWidget {
  final String name;
  final VoidCallback onAvatarTap;
  const _Greeting({required this.name, required this.onAvatarTap});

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
        GestureDetector(
          onTap: onAvatarTap,
          child: Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primaryBg,
            ),
            child: const Icon(Icons.person, size: 22, color: AppColors.primary),
          ),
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
      _PhaseData('准备', Icons.checklist_outlined, trip.stage == TripStage.planning, 2, AppRoutes.planChecklist),
      _PhaseData('出发', Icons.flight_takeoff_outlined, trip.stage == TripStage.traveling, 1, AppRoutes.traveling),
      _PhaseData('回忆', Icons.auto_awesome_outlined, trip.stage == TripStage.finished, 3, AppRoutes.memory),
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
  final String route;
  _PhaseData(this.label, this.icon, this.active, this.count, this.route);
}

class _PhaseCard extends StatelessWidget {
  final _PhaseData data;
  const _PhaseCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push(data.route),
      child: Container(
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
      ),
    );
  }
}

class _TodayTasksCard extends ConsumerWidget {
  final List<TripTask> tasks;
  const _TodayTasksCard({required this.tasks});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (tasks.isEmpty) {
      return TcCard(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: Column(
            children: [
              Icon(Icons.check_circle_outline, size: 40, color: AppColors.primary.withOpacity(0.4)),
              const SizedBox(height: 8),
              const Text('今日没有待办事项', style: TextStyle(fontSize: 14, color: AppColors.textMuted)),
            ],
          ),
        ),
      );
    }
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

// ==================== 探索新地点 ====================

class _ExploreNewHorizons extends StatefulWidget {
  const _ExploreNewHorizons();

  @override
  State<_ExploreNewHorizons> createState() => _ExploreNewHorizonsState();
}

class _ExploreNewHorizonsState extends State<_ExploreNewHorizons> {
  int _selectedRegionIndex = 0;
  final PageController _pageController = PageController(viewportFraction: 0.72);

  late List<ExploreDestination> _allDestinations;

  @override
  void initState() {
    super.initState();
    _allDestinations = MockExploreData.destinations
        .map((d) => ExploreDestination(
              id: d.id,
              country: d.country,
              city: d.city,
              region: d.region,
              rating: d.rating,
              reviewCount: d.reviewCount,
              imageUrl: d.imageUrl,
              isFavorite: d.isFavorite,
            ))
        .toList();
  }

  List<ExploreDestination> get _currentDestinations {
    final region = MockExploreData.regions[_selectedRegionIndex];
    return _allDestinations.where((d) => d.region == region).toList();
  }

  void _toggleFavorite(String id) {
    setState(() {
      final idx = _allDestinations.indexWhere((d) => d.id == id);
      if (idx != -1) {
        final d = _allDestinations[idx];
        _allDestinations[idx] = ExploreDestination(
          id: d.id,
          country: d.country,
          city: d.city,
          region: d.region,
          rating: d.rating,
          reviewCount: d.reviewCount,
          imageUrl: d.imageUrl,
          isFavorite: !d.isFavorite,
        );
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '探索新地点',
          style: AppTypography.h2.copyWith(fontSize: 18),
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 38,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: MockExploreData.regions.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (context, index) {
              final isSelected = index == _selectedRegionIndex;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedRegionIndex = index;
                  });
                  _pageController.jumpToPage(0);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeOut,
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.black : AppColors.surface,
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                    boxShadow: isSelected ? AppShadows.card : null,
                  ),
                  child: Text(
                    MockExploreData.regions[index],
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: isSelected ? AppColors.white : AppColors.textSecondary,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 18),
        SizedBox(
          height: 320,
          child: PageView.builder(
            controller: _pageController,
            itemCount: _currentDestinations.length,
            padEnds: false,
            itemBuilder: (context, index) {
              final dest = _currentDestinations[index];
              return _ExploreDestinationCard(
                destination: dest,
                onFavoriteToggle: () => _toggleFavorite(dest.id),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _ExploreDestinationCard extends StatelessWidget {
  final ExploreDestination destination;
  final VoidCallback onFavoriteToggle;

  const _ExploreDestinationCard({
    required this.destination,
    required this.onFavoriteToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 14),
      child: GestureDetector(
        onTap: () => context.push(AppRoutes.planRecommendation),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.xl),
            boxShadow: AppShadows.elevated,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.xl),
            child: Stack(
              fit: StackFit.expand,
              children: [
                TcNetImage(
                  url: destination.imageUrl,
                  fit: BoxFit.cover,
                ),
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withOpacity(0.0),
                        Colors.black.withOpacity(0.05),
                        Colors.black.withOpacity(0.55),
                      ],
                      stops: const [0.0, 0.5, 1.0],
                    ),
                  ),
                ),
                Positioned(
                  top: 14,
                  right: 14,
                  child: GestureDetector(
                    onTap: onFavoriteToggle,
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        destination.isFavorite
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        size: 18,
                        color: destination.isFavorite
                            ? AppColors.accent
                            : Colors.white,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 18,
                  right: 18,
                  bottom: 18,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        destination.country,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Colors.white.withOpacity(0.8),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        destination.city,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          letterSpacing: -0.5,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.star_rounded,
                                size: 14,
                                color: Color(0xFFFFD700),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                destination.rating.toStringAsFixed(1),
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '(${destination.reviewCount} 评价)',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.white.withOpacity(0.65),
                                ),
                              ),
                            ],
                          ),
                          const Spacer(),
                          GestureDetector(
                            onTap: () => context.push(AppRoutes.planRecommendation),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(AppRadius.pill),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.3),
                                  width: 0.5,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    '了解更多',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white.withOpacity(0.9),
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    size: 10,
                                    color: Colors.white.withOpacity(0.9),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
