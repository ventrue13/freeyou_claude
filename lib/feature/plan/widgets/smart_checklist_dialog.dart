import 'package:flutter/material.dart';
import 'package:travel_companion/core/model/checklist_item.dart';
import 'package:travel_companion/core/theme/theme.dart';
import 'package:travel_companion/data/mock/mock_smart_checklist_data.dart';

/// 智能 CheckList 推荐弹窗
/// 根据目的地自动推荐所需物品，用户可选择性添加
class SmartChecklistDialog extends StatefulWidget {
  final String destination;
  final void Function(List<ChecklistItem>) onConfirm;

  const SmartChecklistDialog({
    super.key,
    required this.destination,
    required this.onConfirm,
  });

  /// 显示弹窗
  static Future<void> show({
    required BuildContext context,
    required String destination,
    required void Function(List<ChecklistItem>) onConfirm,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => SmartChecklistDialog(
        destination: destination,
        onConfirm: onConfirm,
      ),
    );
  }

  @override
  State<SmartChecklistDialog> createState() => _SmartChecklistDialogState();
}

class _SmartChecklistDialogState extends State<SmartChecklistDialog> {
  late final List<SmartChecklistSuggestion> _suggestions;
  final Set<int> _selectedIndices = {};
  bool _selectAll = true;

  @override
  void initState() {
    super.initState();
    _suggestions = SmartChecklistData.getSuggestions(widget.destination);
    // 默认全选
    _selectedIndices.addAll(List.generate(_suggestions.length, (i) => i));
  }

  void _toggleSelectAll() {
    setState(() {
      _selectAll = !_selectAll;
      if (_selectAll) {
        _selectedIndices.addAll(List.generate(_suggestions.length, (i) => i));
      } else {
        _selectedIndices.clear();
      }
    });
  }

  void _toggleItem(int index) {
    setState(() {
      if (_selectedIndices.contains(index)) {
        _selectedIndices.remove(index);
        _selectAll = false;
      } else {
        _selectedIndices.add(index);
        if (_selectedIndices.length == _suggestions.length) {
          _selectAll = true;
        }
      }
    });
  }

  void _confirm() {
    final selected = _selectedIndices
        .map((i) => _suggestions[i].toChecklistItem())
        .toList();
    Navigator.pop(context);
    widget.onConfirm(selected);
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
          ),
          child: Column(
            children: [
              // 顶部拖动手柄
              Center(
                child: Container(
                  margin: const EdgeInsets.only(top: 12, bottom: 8),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.textPlaceholder.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              // 头部
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [AppColors.primary, AppColors.primaryDark],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(AppRadius.lg),
                          ),
                          child: const Icon(
                            Icons.auto_awesome,
                            color: AppColors.white,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '智能清单推荐',
                                style: AppTypography.h3,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '检测到您要去 ${widget.destination}',
                                style: AppTypography.bodySmall.copyWith(
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(AppRadius.md),
                            ),
                            child: Icon(
                              Icons.close,
                              size: 18,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // 全选/取消全选
                    GestureDetector(
                      onTap: _toggleSelectAll,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        decoration: BoxDecoration(
                          color: _selectAll
                              ? AppColors.primary.withOpacity(0.1)
                              : AppColors.surface,
                          borderRadius: BorderRadius.circular(AppRadius.pill),
                          border: Border.all(
                            color: _selectAll
                                ? AppColors.primary.withOpacity(0.3)
                                : AppColors.border,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              _selectAll
                                  ? Icons.check_circle_rounded
                                  : Icons.circle_outlined,
                              size: 18,
                              color: _selectAll ? AppColors.primary : AppColors.textPlaceholder,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              _selectAll ? '取消全选' : '全部选择',
                              style: AppTypography.bodySmall.copyWith(
                                fontWeight: FontWeight.w600,
                                color: _selectAll ? AppColors.primary : AppColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
              // 推荐列表
              Expanded(
                child: ListView.builder(
                  controller: scrollController,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  itemCount: _suggestions.length,
                  itemBuilder: (context, index) {
                    final suggestion = _suggestions[index];
                    final isSelected = _selectedIndices.contains(index);
                    return _SuggestionItem(
                      suggestion: suggestion,
                      isSelected: isSelected,
                      onToggle: () => _toggleItem(index),
                    );
                  },
                ),
              ),
              // 底部按钮
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.black.withOpacity(0.05),
                      blurRadius: 20,
                      offset: const Offset(0, -4),
                    ),
                  ],
                ),
                child: SafeArea(
                  child: Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            height: 52,
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(AppRadius.lg),
                            ),
                            child: Center(
                              child: Text(
                                '跳过',
                                style: AppTypography.body.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 2,
                        child: GestureDetector(
                          onTap: _selectedIndices.isNotEmpty ? _confirm : null,
                          child: Container(
                            height: 52,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: _selectedIndices.isNotEmpty
                                    ? [AppColors.primary, AppColors.primaryDark]
                                    : [AppColors.textPlaceholder, AppColors.textPlaceholder],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(AppRadius.lg),
                              boxShadow: _selectedIndices.isNotEmpty ? AppShadows.button : null,
                            ),
                            child: Center(
                              child: Text(
                                '添加 ${_selectedIndices.length} 项到清单',
                                style: AppTypography.body.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SuggestionItem extends StatelessWidget {
  final SmartChecklistSuggestion suggestion;
  final bool isSelected;
  final VoidCallback onToggle;

  const _SuggestionItem({
    required this.suggestion,
    required this.isSelected,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onToggle,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withOpacity(0.05) : AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(
            color: isSelected
                ? AppColors.primary.withOpacity(0.3)
                : AppColors.border.withOpacity(0.5),
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            // 选择框
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : Colors.transparent,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(
                  color: isSelected ? AppColors.primary : AppColors.textPlaceholder.withOpacity(0.4),
                  width: 2,
                ),
              ),
              child: isSelected
                  ? const Icon(Icons.check, size: 14, color: AppColors.white)
                  : null,
            ),
            const SizedBox(width: 14),
            // 分类图标
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: suggestion.category.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: Icon(
                suggestion.category.icon,
                size: 20,
                color: suggestion.category.color,
              ),
            ),
            const SizedBox(width: 12),
            // 内容
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          suggestion.title,
                          style: AppTypography.body.copyWith(
                            fontWeight: FontWeight.w600,
                            color: isSelected
                                ? AppColors.textPrimary
                                : AppColors.textPrimary.withOpacity(0.7),
                          ),
                        ),
                      ),
                      if (suggestion.leadTimeDays != null)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: suggestion.leadTimeDays! <= 7
                                ? const Color(0xFFFEE2E2)
                                : const Color(0xFFFFF7ED),
                            borderRadius: BorderRadius.circular(AppRadius.sm),
                          ),
                          child: Text(
                            '提前${suggestion.leadTimeDays}天',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: suggestion.leadTimeDays! <= 7
                                  ? const Color(0xFFDC2626)
                                  : const Color(0xFFF97316),
                            ),
                          ),
                        ),
                    ],
                  ),
                  if (suggestion.note != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      suggestion.note!,
                      style: AppTypography.caption.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
