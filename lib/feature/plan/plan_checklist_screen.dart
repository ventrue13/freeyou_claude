import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:travel_companion/core/model/checklist_item.dart';
import 'package:travel_companion/core/theme/theme.dart';
import 'package:travel_companion/core/widgets/gradient_background.dart';
import 'package:travel_companion/core/widgets/tc_card.dart';
import 'package:travel_companion/core/widgets/tc_top_bar.dart';
import 'package:travel_companion/data/repository/plan_repository.dart';

class PlanChecklistScreen extends ConsumerWidget {
  const PlanChecklistScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(checklistProvider);
    final checkedCount = items.where((i) => i.checked).length;

    final critical = items.where((i) => i.priority == ChecklistPriority.critical).toList();
    final important = items.where((i) => i.priority == ChecklistPriority.important).toList();
    final optional = items.where((i) => i.priority == ChecklistPriority.optional).toList();

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GradientBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              const TcTopBar(titleText: '行前准备'),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
                  children: [
                    // 进度头部
                    _ProgressHeader(checked: checkedCount, total: items.length),
                    const SizedBox(height: 20),
                    // 必备
                    if (critical.isNotEmpty) ...[
                      _SectionTitle(priority: ChecklistPriority.critical, count: critical.length),
                      const SizedBox(height: 8),
                      ...critical.map((item) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: _ChecklistCard(item: item, onToggle: () {
                          ref.read(checklistProvider.notifier).toggle(item.id);
                        }),
                      )),
                      const SizedBox(height: 16),
                    ],
                    // 重要
                    if (important.isNotEmpty) ...[
                      _SectionTitle(priority: ChecklistPriority.important, count: important.length),
                      const SizedBox(height: 8),
                      ...important.map((item) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: _ChecklistCard(item: item, onToggle: () {
                          ref.read(checklistProvider.notifier).toggle(item.id);
                        }),
                      )),
                      const SizedBox(height: 16),
                    ],
                    // 可选
                    if (optional.isNotEmpty) ...[
                      _SectionTitle(priority: ChecklistPriority.optional, count: optional.length),
                      const SizedBox(height: 8),
                      ...optional.map((item) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: _ChecklistCard(item: item, onToggle: () {
                          ref.read(checklistProvider.notifier).toggle(item.id);
                        }),
                      )),
                    ],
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

class _ProgressHeader extends StatelessWidget {
  final int checked;
  final int total;
  const _ProgressHeader({required this.checked, required this.total});

  @override
  Widget build(BuildContext context) {
    final progress = total > 0 ? checked / total : 0.0;
    return TcCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '$checked / $total 已准备',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textPrimary),
              ),
              Text(
                '${(progress * 100).toInt()}%',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.primary),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.pill),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: AppColors.primaryBg,
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final ChecklistPriority priority;
  final int count;
  const _SectionTitle({required this.priority, required this.count});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: priority.color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          '${priority.label} ($count)',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: priority.color,
          ),
        ),
      ],
    );
  }
}

class _ChecklistCard extends StatelessWidget {
  final ChecklistItem item;
  final VoidCallback onToggle;
  const _ChecklistCard({required this.item, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onToggle,
      child: TcCard(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: item.category.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(item.category.icon, size: 16, color: item.category.color),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: item.checked ? AppColors.textMuted : AppColors.textPrimary,
                      decoration: item.checked ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  if (item.note != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      item.note!,
                      style: const TextStyle(fontSize: 11, color: AppColors.textMuted),
                    ),
                  ],
                ],
              ),
            ),
            Icon(
              item.checked ? Icons.check_circle_rounded : Icons.circle_outlined,
              size: 22,
              color: item.checked ? AppColors.primary : AppColors.textPlaceholder,
            ),
          ],
        ),
      ),
    );
  }
}
