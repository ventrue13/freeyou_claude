import 'package:flutter/material.dart';

/// CheckList 优先级
enum ChecklistPriority { critical, important, optional }

extension ChecklistPriorityX on ChecklistPriority {
  String get label {
    switch (this) {
      case ChecklistPriority.critical: return '必备';
      case ChecklistPriority.important: return '重要';
      case ChecklistPriority.optional: return '可选';
    }
  }

  Color get color {
    switch (this) {
      case ChecklistPriority.critical: return const Color(0xFFEF4444);
      case ChecklistPriority.important: return const Color(0xFFF97316);
      case ChecklistPriority.optional: return const Color(0xFF6B7280);
    }
  }

  Color get bgColor {
    switch (this) {
      case ChecklistPriority.critical: return const Color(0xFFFEE2E2);
      case ChecklistPriority.important: return const Color(0xFFFFF7ED);
      case ChecklistPriority.optional: return const Color(0xFFF3F4F6);
    }
  }
}

/// CheckList 分类
enum ChecklistCategory { documents, electronics, clothing, medicine, money, other }

extension ChecklistCategoryX on ChecklistCategory {
  String get label {
    switch (this) {
      case ChecklistCategory.documents: return '证件';
      case ChecklistCategory.electronics: return '电子';
      case ChecklistCategory.clothing: return '衣物';
      case ChecklistCategory.medicine: return '药品';
      case ChecklistCategory.money: return '财务';
      case ChecklistCategory.other: return '其他';
    }
  }

  IconData get icon {
    switch (this) {
      case ChecklistCategory.documents: return Icons.badge_outlined;
      case ChecklistCategory.electronics: return Icons.devices_outlined;
      case ChecklistCategory.clothing: return Icons.checkroom_outlined;
      case ChecklistCategory.medicine: return Icons.medical_services_outlined;
      case ChecklistCategory.money: return Icons.account_balance_wallet_outlined;
      case ChecklistCategory.other: return Icons.inventory_2_outlined;
    }
  }

  Color get color {
    switch (this) {
      case ChecklistCategory.documents: return const Color(0xFF4F46E5);
      case ChecklistCategory.electronics: return const Color(0xFF3B82F6);
      case ChecklistCategory.clothing: return const Color(0xFFEC4899);
      case ChecklistCategory.medicine: return const Color(0xFF10B981);
      case ChecklistCategory.money: return const Color(0xFFF97316);
      case ChecklistCategory.other: return const Color(0xFF6B7280);
    }
  }
}

/// 行前 CheckList 条目
class ChecklistItem {
  final String id;
  final String title;
  final ChecklistCategory category;
  final ChecklistPriority priority;
  final bool checked;
  final String? note;

  const ChecklistItem({
    required this.id,
    required this.title,
    required this.category,
    required this.priority,
    this.checked = false,
    this.note,
  });

  ChecklistItem copyWith({bool? checked}) {
    return ChecklistItem(
      id: id,
      title: title,
      category: category,
      priority: priority,
      checked: checked ?? this.checked,
      note: note,
    );
  }
}
