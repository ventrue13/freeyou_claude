import 'package:flutter/material.dart';

/// 预算分类
enum BudgetCategory { transport, accommodation, food, tickets, shopping, emergency }

extension BudgetCategoryX on BudgetCategory {
  String get label {
    switch (this) {
      case BudgetCategory.transport: return '交通';
      case BudgetCategory.accommodation: return '住宿';
      case BudgetCategory.food: return '餐饮';
      case BudgetCategory.tickets: return '门票';
      case BudgetCategory.shopping: return '购物';
      case BudgetCategory.emergency: return '应急';
    }
  }

  IconData get icon {
    switch (this) {
      case BudgetCategory.transport: return Icons.flight_outlined;
      case BudgetCategory.accommodation: return Icons.hotel_outlined;
      case BudgetCategory.food: return Icons.restaurant_outlined;
      case BudgetCategory.tickets: return Icons.confirmation_number_outlined;
      case BudgetCategory.shopping: return Icons.shopping_bag_outlined;
      case BudgetCategory.emergency: return Icons.shield_outlined;
    }
  }

  Color get color {
    switch (this) {
      case BudgetCategory.transport: return const Color(0xFF3B82F6);
      case BudgetCategory.accommodation: return const Color(0xFFA855F7);
      case BudgetCategory.food: return const Color(0xFFF97316);
      case BudgetCategory.tickets: return const Color(0xFF10B981);
      case BudgetCategory.shopping: return const Color(0xFFEC4899);
      case BudgetCategory.emergency: return const Color(0xFF6B7280);
    }
  }

  Color get bgColor {
    switch (this) {
      case BudgetCategory.transport: return const Color(0xFFEFF6FF);
      case BudgetCategory.accommodation: return const Color(0xFFFAF5FF);
      case BudgetCategory.food: return const Color(0xFFFFF7ED);
      case BudgetCategory.tickets: return const Color(0xFFECFDF5);
      case BudgetCategory.shopping: return const Color(0xFFFDF2F8);
      case BudgetCategory.emergency: return const Color(0xFFF3F4F6);
    }
  }
}

/// 单项预算
class BudgetItem {
  final BudgetCategory category;
  final double amount;
  final double? spent;

  const BudgetItem({
    required this.category,
    required this.amount,
    this.spent,
  });

  double get percentage => amount > 0 ? (spent ?? 0) / amount : 0;
  bool get isOverBudget => (spent ?? 0) > amount;
}

/// 预算计划
class BudgetPlan {
  final String tripId;
  final double totalBudget;
  final List<BudgetItem> items;

  const BudgetPlan({
    required this.tripId,
    required this.totalBudget,
    required this.items,
  });

  double get allocated => items.fold(0.0, (s, i) => s + i.amount);
  double get remaining => totalBudget - allocated;
  double get totalSpent => items.fold(0.0, (s, i) => s + (i.spent ?? 0));
}
