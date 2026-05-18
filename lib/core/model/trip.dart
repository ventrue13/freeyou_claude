import 'trip_day.dart';

/// 行程阶段
enum TripStage {
  planning,     // 规划中
  traveling,    // 旅行中
  finished,     // 已结束（回忆）
}

extension TripStageX on TripStage {
  String get label {
    switch (this) {
      case TripStage.planning:  return '规划中';
      case TripStage.traveling: return '旅行中';
      case TripStage.finished:  return '回忆';
    }
  }
}

/// 行程主体
class Trip {
  final String id;
  final String userId;
  final String title;            // 日本 · 东京之旅
  final String destination;      // 东京, 日本
  final String? coverImageUrl;
  final DateTime startDate;
  final DateTime endDate;
  final List<String> preferences; // [文化探索, 美食, 拍照]
  final double? budgetMin;
  final double? budgetMax;
  final TripStage stage;
  final int? currentDayNumber;   // 旅行中时的当前第N天
  final List<TripDay> days;
  final int? plannedTaskCount;
  final int? completedTaskCount;
  final int? memoryCount;
  final double? temperatureC;    // 当前天气

  const Trip({
    required this.id,
    required this.userId,
    required this.title,
    required this.destination,
    this.coverImageUrl,
    required this.startDate,
    required this.endDate,
    this.preferences = const [],
    this.budgetMin,
    this.budgetMax,
    this.stage = TripStage.planning,
    this.currentDayNumber,
    this.days = const [],
    this.plannedTaskCount,
    this.completedTaskCount,
    this.memoryCount,
    this.temperatureC,
  });

  int get totalDays => endDate.difference(startDate).inDays + 1;
  int get totalNights => endDate.difference(startDate).inDays;

  /// 出发倒计时（天）；若已出发返回负数（行程中第N天）
  int daysUntilStart(DateTime now) {
    final today = DateTime(now.year, now.month, now.day);
    final start = DateTime(startDate.year, startDate.month, startDate.day);
    return start.difference(today).inDays;
  }

  String get dateRangeLabel {
    final m1 = startDate.month;
    final d1 = startDate.day;
    final m2 = endDate.month;
    final d2 = endDate.day;
    return '$m1月$d1日 - $m2月$d2日 (${totalDays}天${totalNights}晚)';
  }
}
