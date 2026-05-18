import 'package:flutter/material.dart';

/// 待办任务的图标分类
enum TaskCategory {
  hotel,
  exchange,
  map,
  visa,
  packing,
  other,
}

extension TaskCategoryX on TaskCategory {
  Color get iconColor {
    switch (this) {
      case TaskCategory.hotel:    return const Color(0xFF10B981);
      case TaskCategory.exchange: return const Color(0xFF3B82F6);
      case TaskCategory.map:      return const Color(0xFFF97316);
      case TaskCategory.visa:     return const Color(0xFFA855F7);
      case TaskCategory.packing:  return const Color(0xFFEC4899);
      case TaskCategory.other:    return const Color(0xFF6B7280);
    }
  }

  Color get bgColor {
    switch (this) {
      case TaskCategory.hotel:    return const Color(0xFFECFDF5);
      case TaskCategory.exchange: return const Color(0xFFEFF6FF);
      case TaskCategory.map:      return const Color(0xFFFFF7ED);
      case TaskCategory.visa:     return const Color(0xFFFAF5FF);
      case TaskCategory.packing:  return const Color(0xFFFDF2F8);
      case TaskCategory.other:    return const Color(0xFFF3F4F6);
    }
  }

  IconData get icon {
    switch (this) {
      case TaskCategory.hotel:    return Icons.access_time_rounded;
      case TaskCategory.exchange: return Icons.account_balance_wallet_outlined;
      case TaskCategory.map:      return Icons.map_outlined;
      case TaskCategory.visa:     return Icons.assignment_outlined;
      case TaskCategory.packing:  return Icons.luggage_outlined;
      case TaskCategory.other:    return Icons.check_circle_outline;
    }
  }
}

/// 旅行中的待办任务
class TripTask {
  final String id;
  final String tripId;
  final String title;
  final String dueLabel;         // "今天 18:00 前"、"明天"
  final TaskCategory category;
  final bool done;

  const TripTask({
    required this.id,
    required this.tripId,
    required this.title,
    required this.dueLabel,
    this.category = TaskCategory.other,
    this.done = false,
  });

  TripTask copyWith({bool? done}) {
    return TripTask(
      id: id,
      tripId: tripId,
      title: title,
      dueLabel: dueLabel,
      category: category,
      done: done ?? this.done,
    );
  }
}
