import 'package:flutter/material.dart';

/// 旅行实时播报
class TravelBroadcast {
  final String id;
  final BroadcastType type;
  final String title;
  final String message;
  final DateTime triggerTime;
  final bool isRead;
  final BroadcastPriority priority;

  const TravelBroadcast({
    required this.id,
    required this.type,
    required this.title,
    required this.message,
    required this.triggerTime,
    this.isRead = false,
    this.priority = BroadcastPriority.normal,
  });

  TravelBroadcast copyWith({bool? isRead}) {
    return TravelBroadcast(
      id: id,
      type: type,
      title: title,
      message: message,
      triggerTime: triggerTime,
      isRead: isRead ?? this.isRead,
      priority: priority,
    );
  }
}

enum BroadcastType {
  mealTime,      // 饭点提醒
  weatherAlert,  // 天气预警
  closingSoon,   // 即将闭园
  locationTrigger, // 位置触发讲解
  scheduleReminder, // 行程提醒
  safetyTip,     // 安全提示
}

extension BroadcastTypeX on BroadcastType {
  String get label {
    switch (this) {
      case BroadcastType.mealTime: return '用餐提醒';
      case BroadcastType.weatherAlert: return '天气预警';
      case BroadcastType.closingSoon: return '闭园提醒';
      case BroadcastType.locationTrigger: return '位置触发';
      case BroadcastType.scheduleReminder: return '行程提醒';
      case BroadcastType.safetyTip: return '安全提示';
    }
  }

  String get icon {
    switch (this) {
      case BroadcastType.mealTime: return '🍜';
      case BroadcastType.weatherAlert: return '🌧️';
      case BroadcastType.closingSoon: return '🕐';
      case BroadcastType.locationTrigger: return '📍';
      case BroadcastType.scheduleReminder: return '📋';
      case BroadcastType.safetyTip: return '⚠️';
    }
  }
}

enum BroadcastPriority { low, normal, high, urgent }

extension BroadcastPriorityX on BroadcastPriority {
  Color get color {
    switch (this) {
      case BroadcastPriority.low: return const Color(0xFF6B7280);
      case BroadcastPriority.normal: return const Color(0xFF3B82F6);
      case BroadcastPriority.high: return const Color(0xFFF97316);
      case BroadcastPriority.urgent: return const Color(0xFFEF4444);
    }
  }
}
