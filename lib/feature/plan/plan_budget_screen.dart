import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:travel_companion/core/model/budget_item.dart';
import 'package:travel_companion/core/theme/theme.dart';
import 'package:travel_companion/core/widgets/gradient_background.dart';
import 'package:travel_companion/core/widgets/tc_card.dart';
import 'package:travel_companion/core/widgets/tc_top_bar.dart';
import 'package:travel_companion/data/repository/plan_repository.dart';

class PlanBudgetScreen extends ConsumerWidget {
  const PlanBudgetScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final budget = ref.watch(budgetPlanProvider);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GradientBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              const TcTopBar(titleText: '预算规划'),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
                  children: [
                    // 环形图
                    _BudgetDonutCard(budget: budget),
                    const SizedBox(height: 16),
                    // 总计行
                    _TotalRow(budget: budget),
                    const SizedBox(height: 20),
                    // 分类列表
                    ...budget.items.map((item) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _CategoryCard(item: item, total: budget.totalBudget),
                    )),
                    const SizedBox(height: 16),
                    // AI 建议
                    _SuggestionCard(),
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

class _BudgetDonutCard extends StatelessWidget {
  final BudgetPlan budget;
  const _BudgetDonutCard({required this.budget});

  @override
  Widget build(BuildContext context) {
    return TcCard(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          SizedBox(
            width: 160,
            height: 160,
            child: CustomPaint(
              painter: _DonutPainter(items: budget.items, total: budget.totalBudget),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('总预算', style: TextStyle(fontSize: 12, color: AppColors.textMuted)),
                    const SizedBox(height: 4),
                    Text(
                      '¥${budget.totalBudget.toInt()}',
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.textPrimary),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          // 图例
          Wrap(
            spacing: 16,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: budget.items.map((item) => Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(width: 8, height: 8, decoration: BoxDecoration(color: item.category.color, shape: BoxShape.circle)),
                const SizedBox(width: 4),
                Text(item.category.label, style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
              ],
            )).toList(),
          ),
        ],
      ),
    );
  }
}

class _DonutPainter extends CustomPainter {
  final List<BudgetItem> items;
  final double total;
  _DonutPainter({required this.items, required this.total});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 12;
    const strokeWidth = 20.0;
    var startAngle = -pi / 2;

    for (final item in items) {
      final sweep = (item.amount / total) * 2 * pi;
      final paint = Paint()
        ..color = item.category.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweep - 0.04,
        false,
        paint,
      );
      startAngle += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _TotalRow extends StatelessWidget {
  final BudgetPlan budget;
  const _TotalRow({required this.budget});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _MiniStat(label: '已分配', value: '¥${budget.allocated.toInt()}', color: AppColors.primary)),
        const SizedBox(width: 10),
        Expanded(child: _MiniStat(label: '剩余', value: '¥${budget.remaining.toInt()}', color: AppColors.textMuted)),
        const SizedBox(width: 10),
        Expanded(child: _MiniStat(label: '已花费', value: '¥${budget.totalSpent.toInt()}', color: AppColors.accent)),
      ],
    );
  }
}

class _MiniStat extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const _MiniStat({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return TcCard(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      child: Column(
        children: [
          Text(label, style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
          const SizedBox(height: 4),
          Text(value, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: color)),
        ],
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final BudgetItem item;
  final double total;
  const _CategoryCard({required this.item, required this.total});

  @override
  Widget build(BuildContext context) {
    final pct = (item.amount / total * 100).toInt();
    final spentPct = item.amount > 0 ? ((item.spent ?? 0) / item.amount).clamp(0.0, 1.5) : 0.0;

    return TcCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: item.category.bgColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(item.category.icon, size: 18, color: item.category.color),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.category.label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                    Text('占比 $pct%', style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('¥${item.amount.toInt()}', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
                  if (item.spent != null)
                    Text(
                      '已花 ¥${item.spent!.toInt()}',
                      style: TextStyle(
                        fontSize: 11,
                        color: item.isOverBudget ? AppColors.accent : AppColors.textMuted,
                        fontWeight: item.isOverBudget ? FontWeight.w600 : FontWeight.w400,
                      ),
                    ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          // 进度条
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.pill),
            child: LinearProgressIndicator(
              value: spentPct.toDouble(),
              minHeight: 6,
              backgroundColor: item.category.bgColor,
              valueColor: AlwaysStoppedAnimation<Color>(
                item.isOverBudget ? AppColors.accent : item.category.color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SuggestionCard extends StatelessWidget {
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
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: AppColors.gradientPrimary),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.auto_awesome, size: 18, color: Colors.white),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('AI 建议', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.primary)),
                SizedBox(height: 2),
                Text(
                  '根据5天行程，建议餐饮占比25-30%，购物可适当缩减',
                  style: TextStyle(fontSize: 12, color: AppColors.textSecondary, height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
