import 'budget_item.dart';

/// 花费记录
class ExpenseRecord {
  final String id;
  final String title;
  final BudgetCategory category;
  final double amount;
  final DateTime date;
  final String? note;

  const ExpenseRecord({
    required this.id,
    required this.title,
    required this.category,
    required this.amount,
    required this.date,
    this.note,
  });
}
