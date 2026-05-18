import 'package:flutter/material.dart';

/// 实时播报类型
enum AlertType { meal, weather, closing, traffic, custom }

extension AlertTypeX on AlertType {
  String get label {
    switch (this) {
      case AlertType.meal: return '用餐';
      case AlertType.weather: return '天气';
      case AlertType.closing: return '闭园';
      case AlertType.traffic: return '交通';
      case AlertType.custom: return '提醒';
    }
  }

  IconData get icon {
    switch (this) {
      case AlertType.meal: return Icons.restaurant_outlined;
      case AlertType.weather: return Icons.umbrella_outlined;
      case AlertType.closing: return Icons.access_time_outlined;
      case AlertType.traffic: return Icons.directions_bus_outlined;
      case AlertType.custom: return Icons.notifications_outlined;
    }
  }

  Color get color {
    switch (this) {
      case AlertType.meal: return const Color(0xFFF97316);
      case AlertType.weather: return const Color(0xFF3B82F6);
      case AlertType.closing: return const Color(0xFFEF4444);
      case AlertType.traffic: return const Color(0xFF10B981);
      case AlertType.custom: return const Color(0xFFA855F7);
    }
  }

  Color get bgColor {
    switch (this) {
      case AlertType.meal: return const Color(0xFFFFF7ED);
      case AlertType.weather: return const Color(0xFFEFF6FF);
      case AlertType.closing: return const Color(0xFFFEE2E2);
      case AlertType.traffic: return const Color(0xFFECFDF5);
      case AlertType.custom: return const Color(0xFFFAF5FF);
    }
  }
}

/// 实时播报条目
class LiveAlert {
  final String id;
  final String message;
  final AlertType type;
  final DateTime timestamp;
  final bool dismissed;

  const LiveAlert({
    required this.id,
    required this.message,
    required this.type,
    required this.timestamp,
    this.dismissed = false,
  });

  LiveAlert copyWith({bool? dismissed}) {
    return LiveAlert(
      id: id,
      message: message,
      type: type,
      timestamp: timestamp,
      dismissed: dismissed ?? this.dismissed,
    );
  }
}
