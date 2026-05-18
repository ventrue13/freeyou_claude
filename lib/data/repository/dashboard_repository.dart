import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/model/checkin_point.dart';
import '../../core/model/live_alert.dart';
import '../mock/mock_dashboard_data.dart';

/// 实时播报（支持关闭）
class AlertsNotifier extends StateNotifier<List<LiveAlert>> {
  AlertsNotifier(super.initial);

  void dismiss(String id) {
    state = [
      for (final a in state)
        if (a.id == id) a.copyWith(dismissed: true) else a,
    ];
  }

  List<LiveAlert> get active => state.where((a) => !a.dismissed).toList();
}

final liveAlertsProvider =
    StateNotifierProvider<AlertsNotifier, List<LiveAlert>>((ref) {
  return AlertsNotifier(MockDashboardData.liveAlerts);
});

/// 打卡点（支持打卡切换）
class CheckinNotifier extends StateNotifier<List<CheckinPoint>> {
  CheckinNotifier(super.initial);

  void checkin(String id) {
    state = [
      for (final p in state)
        if (p.id == id)
          p.copyWith(checkedIn: true, checkedAt: DateTime.now())
        else
          p,
    ];
  }

  int get checkedCount => state.where((p) => p.checkedIn).length;
}

final checkinPointsProvider =
    StateNotifierProvider<CheckinNotifier, List<CheckinPoint>>((ref) {
  return CheckinNotifier(MockDashboardData.checkinPoints);
});

/// 今日任务完成情况
final todayTaskCompletionProvider = Provider<({int total, int done})>((ref) {
  return (total: MockDashboardData.todayTaskTotal, done: MockDashboardData.todayTaskDone);
});
