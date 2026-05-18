import 'package:flutter/material.dart';

/// 天气与穿搭建议
class WeatherDay {
  final DateTime date;
  final String condition;
  final int tempHigh;
  final int tempLow;
  final String outfitTip;
  final List<String> alerts;

  const WeatherDay({
    required this.date,
    required this.condition,
    required this.tempHigh,
    required this.tempLow,
    required this.outfitTip,
    this.alerts = const [],
  });

  IconData get icon {
    switch (condition) {
      case '晴': return Icons.wb_sunny_outlined;
      case '多云': return Icons.cloud_outlined;
      case '阴': return Icons.cloud;
      case '小雨': return Icons.grain;
      case '大雨': return Icons.thunderstorm_outlined;
      default: return Icons.wb_sunny_outlined;
    }
  }

  Color get iconColor {
    switch (condition) {
      case '晴': return const Color(0xFFF59E0B);
      case '多云': return const Color(0xFF6B7280);
      case '阴': return const Color(0xFF9CA3AF);
      case '小雨': return const Color(0xFF3B82F6);
      case '大雨': return const Color(0xFF1D4ED8);
      default: return const Color(0xFFF59E0B);
    }
  }
}
