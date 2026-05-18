import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:travel_companion/app.dart';
import 'package:travel_companion/core/model/budget_item.dart';
import 'package:travel_companion/core/model/checklist_item.dart';
import 'package:travel_companion/core/model/weather_day.dart';
import 'package:travel_companion/core/theme/theme.dart';
import 'package:travel_companion/core/widgets/gradient_background.dart';
import 'package:travel_companion/core/widgets/tc_card.dart';
import 'package:travel_companion/core/widgets/tc_section_header.dart';
import 'package:travel_companion/core/widgets/tc_top_bar.dart';
import 'package:travel_companion/data/repository/plan_repository.dart';
import 'package:travel_companion/data/repository/trip_repository.dart';

class PlanScreen extends ConsumerWidget {
  const PlanScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trip = ref.watch(activeTripProvider);
    final checklist = ref.watch(checklistProvider);
    final budget = ref.watch(budgetPlanProvider);
    final weather = ref.watch(weatherForecastProvider);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GradientBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              TcTopBar(
                titleText: '行程规划',
                showBack: false,
                trailing: const Icon(Icons.more_horiz, color: AppColors.textPrimary),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
                  children: [
                    // 行程摘要卡片
                    _TripSummaryCard(
                      destination: trip.destination,
                      dateLabel: trip.dateRangeLabel,
                      preferences: trip.preferences,
                    ),
                    const SizedBox(height: 24),
                    // 4个功能入口
                    _QuickActionGrid(context: context),
                    const SizedBox(height: 28),
                    // CheckList 预览
                    TcSectionHeader(
                      title: '行前准备',
                      action: '查看全部',
                      onTap: () => context.push(AppRoutes.planChecklist),
                    ),
                    const SizedBox(height: 12),
                    _ChecklistPreview(items: checklist),
                    const SizedBox(height: 24),
                    // 预算概览
                    TcSectionHeader(
                      title: '预算分配',
                      action: '详情',
                      onTap: () => context.push(AppRoutes.planBudget),
                    ),
                    const SizedBox(height: 12),
                    _BudgetOverviewCard(budget: budget),
                    const SizedBox(height: 24),
                    // 天气穿搭
                    TcSectionHeader(
                      title: '天气 & 穿搭',
                      action: '查看详情',
                      onTap: () => context.push(AppRoutes.planWeatherOutfit),
                    ),
                    const SizedBox(height: 12),
                    _WeatherStrip(days: weather),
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

/// 行程摘要卡片
class _TripSummaryCard extends StatelessWidget {
  final String destination;
  final String dateLabel;
  final List<String> preferences;

  const _TripSummaryCard({
    required this.destination,
    required this.dateLabel,
    required this.preferences,
  });

  @override
  Widget build(BuildContext context) {
    return TcCard(
      gradient: const LinearGradient(
        colors: AppColors.gradientPrimary,
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.flight_takeoff, size: 20, color: Colors.white),
              const SizedBox(width: 8),
              Text(
                destination,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            dateLabel,
            style: TextStyle(fontSize: 13, color: Colors.white.withOpacity(0.85)),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: preferences.map((p) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(AppRadius.pill),
              ),
              child: Text(
                p,
                style: const TextStyle(fontSize: 11, color: Colors.white, fontWeight: FontWeight.w500),
              ),
            )).toList(),
          ),
        ],
      ),
    );
  }
}

/// 4个功能入口网格
class _QuickActionGrid extends StatelessWidget {
  final BuildContext context;
  const _QuickActionGrid({required this.context});

  @override
  Widget build(BuildContext context) {
    final actions = [
      _ActionItem('景点推荐', Icons.place_outlined, AppColors.gradientSunset, AppRoutes.planRecommendation),
      _ActionItem('行前清单', Icons.checklist_outlined, AppColors.gradientOcean, AppRoutes.planChecklist),
      _ActionItem('预算规划', Icons.pie_chart_outline, AppColors.gradientWarm, AppRoutes.planBudget),
      _ActionItem('天气穿搭', Icons.wb_sunny_outlined, [const Color(0xFF3DAD6F), const Color(0xFF2E9E88)], AppRoutes.planWeatherOutfit),
    ];

    return Row(
      children: actions.map((a) {
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(right: a == actions.last ? 0 : 10),
            child: GestureDetector(
              onTap: a.route != null ? () => context.push(a.route!) : null,
              child: TcCard(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Column(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(colors: a.gradient),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(a.icon, size: 22, color: Colors.white),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      a.label,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _ActionItem {
  final String label;
  final IconData icon;
  final List<Color> gradient;
  final String? route;
  _ActionItem(this.label, this.icon, this.gradient, this.route);
}

/// CheckList 预览（前3项未完成）
class _ChecklistPreview extends StatelessWidget {
  final List<ChecklistItem> items;
  const _ChecklistPreview({required this.items});

  @override
  Widget build(BuildContext context) {
    final unchecked = items.where((i) => !i.checked).take(3).toList();
    final doneCount = items.where((i) => i.checked).length;

    return TcCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          // 进度条
          Row(
            children: [
              Text(
                '$doneCount/${items.length}',
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.primary),
              ),
              const SizedBox(width: 8),
              const Text('已准备', style: TextStyle(fontSize: 12, color: AppColors.textMuted)),
              const Spacer(),
              SizedBox(
                width: 100,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: items.isEmpty ? 0 : doneCount / items.length,
                    backgroundColor: AppColors.border,
                    valueColor: const AlwaysStoppedAnimation(AppColors.primary),
                    minHeight: 6,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...unchecked.map((item) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: item.priority.color,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 10),
                Icon(item.category.icon, size: 16, color: item.category.color),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    item.title,
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.textPrimary),
                  ),
                ),
                Text(
                  item.priority.label,
                  style: TextStyle(fontSize: 10, color: item.priority.color, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }
}

/// 预算概览卡片
class _BudgetOverviewCard extends StatelessWidget {
  final BudgetPlan budget;
  const _BudgetOverviewCard({required this.budget});

  @override
  Widget build(BuildContext context) {
    return TcCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '¥ ${budget.totalBudget.toInt()}',
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.textPrimary),
                  ),
                  const SizedBox(height: 2),
                  const Text('总预算 / 人', style: TextStyle(fontSize: 11, color: AppColors.textMuted)),
                ],
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: AppColors.primaryBg,
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
                child: Text(
                  '剩余 ¥${budget.remaining.toInt()}',
                  style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.primary),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // 分类条形图
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: SizedBox(
              height: 8,
              child: Row(
                children: budget.items.map((item) {
                  final ratio = item.amount / budget.totalBudget;
                  return Expanded(
                    flex: (ratio * 100).toInt(),
                    child: Container(
                      margin: const EdgeInsets.only(right: 1),
                      color: item.category.color,
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          const SizedBox(height: 12),
          // 分类标签
          Wrap(
            spacing: 12,
            runSpacing: 6,
            children: budget.items.map((item) => Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(width: 8, height: 8, decoration: BoxDecoration(color: item.category.color, shape: BoxShape.circle)),
                const SizedBox(width: 4),
                Text('${item.category.label} ¥${item.amount.toInt()}', style: const TextStyle(fontSize: 10, color: AppColors.textMuted)),
              ],
            )).toList(),
          ),
        ],
      ),
    );
  }
}

/// 天气横向滚动条
class _WeatherStrip extends StatelessWidget {
  final List<WeatherDay> days;
  const _WeatherStrip({required this.days});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: days.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, i) => _WeatherDayCard(day: days[i], index: i),
      ),
    );
  }
}

class _WeatherDayCard extends StatelessWidget {
  final WeatherDay day;
  final int index;
  const _WeatherDayCard({required this.day, required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        boxShadow: AppShadows.card,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            index == 0 ? '今天' : 'Day ${index + 1}',
            style: const TextStyle(fontSize: 11, color: AppColors.textMuted, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 6),
          Icon(day.icon, size: 24, color: day.iconColor),
          const SizedBox(height: 6),
          Text(
            '${day.tempHigh}°/${day.tempLow}°',
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
          ),
          const SizedBox(height: 4),
          Text(
            day.condition,
            style: const TextStyle(fontSize: 10, color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }
}
