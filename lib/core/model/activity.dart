import 'package:flutter/material.dart';

/// 行程活动类型
enum ActivityType {
  transport,    // 交通
  scenic,       // 景点
  food,         // 美食
  hotel,        // 住宿
  shopping,     // 购物
  other,        // 其他
}

extension ActivityTypeX on ActivityType {
  String get label {
    switch (this) {
      case ActivityType.transport: return '交通';
      case ActivityType.scenic:    return '景点';
      case ActivityType.food:      return '美食';
      case ActivityType.hotel:     return '住宿';
      case ActivityType.shopping:  return '购物';
      case ActivityType.other:     return '其他';
    }
  }

  Color get color {
    switch (this) {
      case ActivityType.transport: return const Color(0xFF3B82F6);
      case ActivityType.scenic:    return const Color(0xFF10B981);
      case ActivityType.food:      return const Color(0xFFF97316);
      case ActivityType.hotel:     return const Color(0xFFA855F7);
      case ActivityType.shopping:  return const Color(0xFFEC4899);
      case ActivityType.other:     return const Color(0xFF6B7280);
    }
  }

  Color get bgColor {
    switch (this) {
      case ActivityType.transport: return const Color(0xFFEFF6FF);
      case ActivityType.scenic:    return const Color(0xFFECFDF5);
      case ActivityType.food:      return const Color(0xFFFFF7ED);
      case ActivityType.hotel:     return const Color(0xFFFAF5FF);
      case ActivityType.shopping:  return const Color(0xFFFDF2F8);
      case ActivityType.other:     return const Color(0xFFF3F4F6);
    }
  }

  Color get textColor {
    switch (this) {
      case ActivityType.transport: return const Color(0xFF2563EB);
      case ActivityType.scenic:    return const Color(0xFF059669);
      case ActivityType.food:      return const Color(0xFFEA580C);
      case ActivityType.hotel:     return const Color(0xFF9333EA);
      case ActivityType.shopping:  return const Color(0xFFDB2777);
      case ActivityType.other:     return const Color(0xFF6B7280);
    }
  }
}

/// 活动状态
enum ActivityStatus {
  done,         // 已完成
  ongoing,      // 进行中
  upcoming,     // 待进行
}

/// 单个活动（行程中的一个事件）
class Activity {
  final String id;
  final String tripDayId;
  final String title;
  final String? subtitle;
  final String? imageUrl;
  final String startTime;     // "09:00"
  final String? endTime;      // "10:30"
  final ActivityType type;
  final ActivityStatus status;
  final double? latitude;
  final double? longitude;
  final String? address;
  final int? estimatedMinutes;
  final double? estimatedCost;
  final String? notes;

  const Activity({
    required this.id,
    required this.tripDayId,
    required this.title,
    this.subtitle,
    this.imageUrl,
    required this.startTime,
    this.endTime,
    required this.type,
    this.status = ActivityStatus.upcoming,
    this.latitude,
    this.longitude,
    this.address,
    this.estimatedMinutes,
    this.estimatedCost,
    this.notes,
  });

  Activity copyWith({
    ActivityStatus? status,
  }) {
    return Activity(
      id: id,
      tripDayId: tripDayId,
      title: title,
      subtitle: subtitle,
      imageUrl: imageUrl,
      startTime: startTime,
      endTime: endTime,
      type: type,
      status: status ?? this.status,
      latitude: latitude,
      longitude: longitude,
      address: address,
      estimatedMinutes: estimatedMinutes,
      estimatedCost: estimatedCost,
      notes: notes,
    );
  }
}
