import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:travel_companion/core/model/budget_item.dart';
import 'package:travel_companion/core/model/expense_record.dart';
import 'package:travel_companion/core/theme/theme.dart';
import 'package:travel_companion/core/widgets/gradient_background.dart';
import 'package:travel_companion/core/widgets/tc_card.dart';
import 'package:travel_companion/core/widgets/tc_section_header.dart';
import 'package:travel_companion/core/widgets/tc_top_bar.dart';
import 'package:travel_companion/data/repository/memory_detail_repository.dart';
import 'package:travel_companion/data/repository/plan_repository.dart';

class MemoryExpensesScreen extends ConsumerWidget {
  const MemoryExpensesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expenses = ref.watch(expenseRecordsProvider);
    final budget = ref.watch(budgetPlanProvider);

    final totalSpent = expenses.fold(0.0, (s, e) => s + e.amount);

    // 按分类汇总
    final byCategory = <BudgetCategory, double>{};
    for (final e in expenses) {
      byCategory[e.category] = (byCategory[e.category] ?? 0) + e.amount;
    }

    // 按天汇总
    final byDay = <int, double>{};
    final firstDate = expenses.first.date;
    for (final e in expenses) {
      final day = e.date.difference(firstDate).inDays + 1;
      byDay[day] = (byDay[day] ?? 0) + e.amount;
    }

    // Top 5 花费
    final sorted = [...expenses]..sort((a, b) => b.amount.compareTo(a.amount));
    final top5 = sorted.take(5).toList();

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GradientBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              const TcTopBar(titleText: '花费复盘'),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
                  children: [
                    // 总花费 vs 预算
                    _TotalSpentCard(spent: totalSpent, budget: budget.totalBudget),
                    const SizedBox(height: 16),
                    // 分类饼图
                    _CategoryBreakdown(byCategory: byCategory, total: totalSpent),
                    const SizedBox(height: 16),
                    // 每日花费
                    const TcSectionHeader(title: '每日花费', action: null),
                    const SizedBox(height: 12),
                    _DailySpendingChart(byDay: byDay),
                    const SizedBox(height: 24),
                    // Top 5
                    const TcSectionHeader(title: '花费最多', action: null),
                    const SizedBox(height: 12),
                    ...top5.map((e) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: _ExpenseRow(record: e),
                    )),
                    const SizedBox(height: 16),
                    // 预算对比
                    _BudgetComparisonCard(budget: budget, byCategory: byCategory),
                    const SizedBox(height: 16),
                    // AI 分析
                    _InsightCard(),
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

class _TotalSpentCard extends StatelessWidget {
  final double spent;
  final double budget;
  const _TotalSpentCard({required this.spent, required this.budget});

  @override
  Widget build(BuildContext context) {
    final overBudget = spent > budget;
    return TcCard(
      gradient: LinearGradient(
        colors: overBudget
            ? [const Color(0xFFFEE2E2), const Color(0xFFFFF7ED)]
            : [AppColors.primaryBg, AppColors.surface],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Text('总花费', style: TextStyle(fontSize: 13, color: overBudget ? AppColors.accent : AppColors.textMuted)),
          const SizedBox(height: 4),
          Text(
            '¥${spent.toInt()}',
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: overBudget ? AppColors.accent : AppColors.textPrimary),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('预算 ¥${budget.toInt()}', style: const TextStyle(fontSize: 12, color: AppColors.textMuted)),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: overBudget ? AppColors.accent.withOpacity(0.1) : AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
                child: Text(
                  overBudget ? '超支 ¥${(spent - budget).toInt()}' : '节省 ¥${(budget - spent).toInt()}',
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: overBudget ? AppColors.accent : AppColors.primary),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CategoryBreakdown extends StatelessWidget {
  final Map<BudgetCategory, double> byCategory;
  final double total;
  const _CategoryBreakdown({required this.byCategory, required this.total});

  @override
  Widget build(BuildContext context) {
    final sorted = byCategory.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    return TcCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // 简化饼图
          SizedBox(
            width: 120,
            height: 120,
            child: CustomPaint(
              painter: _PieChartPainter(data: byCategory, total: total),
            ),
          ),
          const SizedBox(height: 16),
          ...sorted.map((e) {
            final pct = (e.value / total * 100).toInt();
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Container(width: 10, height: 10, decoration: BoxDecoration(color: e.key.color, borderRadius: BorderRadius.circular(3))),
                  const SizedBox(width: 8),
                  Text(e.key.label, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                  const Spacer(),
                  Text('¥${e.value.toInt()}', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                  const SizedBox(width: 8),
                  SizedBox(
                    width: 36,
                    child: Text('$pct%', style: const TextStyle(fontSize: 11, color: AppColors.textMuted), textAlign: TextAlign.right),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _PieChartPainter extends CustomPainter {
  final Map<BudgetCategory, double> data;
  final double total;
  _PieChartPainter({required this.data, required this.total});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 4;
    var startAngle = -pi / 2;

    for (final entry in data.entries) {
      final sweep = (entry.value / total) * 2 * pi;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweep - 0.03,
        true,
        Paint()..color = entry.key.color,
      );
      startAngle += sweep;
    }

    // 中心白圆
    canvas.drawCircle(center, radius * 0.55, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _DailySpendingChart extends StatelessWidget {
  final Map<int, double> byDay;
  const _DailySpendingChart({required this.byDay});

  @override
  Widget build(BuildContext context) {
    final maxVal = byDay.values.reduce((a, b) => a > b ? a : b);
    return TcCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: byDay.entries.map((e) {
          final height = maxVal > 0 ? (e.value / maxVal * 80) : 0.0;
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text('¥${(e.value / 1000).toStringAsFixed(1)}k', style: const TextStyle(fontSize: 9, color: AppColors.textMuted)),
                  const SizedBox(height: 4),
                  Container(
                    height: height,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: AppColors.gradientPrimary,
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text('D${e.key}', style: const TextStyle(fontSize: 11, color: AppColors.textMuted, fontWeight: FontWeight.w500)),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _ExpenseRow extends StatelessWidget {
  final ExpenseRecord record;
  const _ExpenseRow({required this.record});

  @override
  Widget build(BuildContext context) {
    return TcCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: record.category.bgColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(record.category.icon, size: 16, color: record.category.color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(record.title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                Text(record.category.label, style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
              ],
            ),
          ),
          Text('¥${record.amount.toInt()}', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
        ],
      ),
    );
  }
}

class _BudgetComparisonCard extends StatelessWidget {
  final BudgetPlan budget;
  final Map<BudgetCategory, double> byCategory;
  const _BudgetComparisonCard({required this.budget, required this.byCategory});

  @override
  Widget build(BuildContext context) {
    return TcCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('预算 vs 实际', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
          const SizedBox(height: 12),
          ...budget.items.map((item) {
            final spent = byCategory[item.category] ?? 0;
            final ratio = item.amount > 0 ? (spent / item.amount).clamp(0.0, 1.5) : 0.0;
            final over = spent > item.amount;
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(item.category.label, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                      const Spacer(),
                      Text('¥${spent.toInt()} / ¥${item.amount.toInt()}', style: TextStyle(fontSize: 11, color: over ? AppColors.accent : AppColors.textMuted)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                    child: LinearProgressIndicator(
                      value: ratio.toDouble(),
                      minHeight: 6,
                      backgroundColor: AppColors.border,
                      valueColor: AlwaysStoppedAnimation<Color>(over ? AppColors.accent : item.category.color),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _InsightCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return TcCard(
      gradient: LinearGradient(
        colors: [AppColors.primaryBg, AppColors.surface],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: AppColors.gradientPrimary),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.insights, size: 18, color: Colors.white),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('AI 花费分析', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.primary)),
                SizedBox(height: 4),
                Text(
                  '餐饮花费超出预算20%，主要集中在Day3迪士尼。购物占比较高(27%)，建议下次旅行提前设定购物清单控制冲动消费。交通费用控制得当，JR Pass节省了约¥3000。',
                  style: TextStyle(fontSize: 12, color: AppColors.textSecondary, height: 1.5),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
