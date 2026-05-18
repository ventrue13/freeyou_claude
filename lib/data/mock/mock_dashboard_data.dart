import '../../core/model/checkin_point.dart';
import '../../core/model/live_alert.dart';

/// 行程 Dashboard Mock 数据
class MockDashboardData {
  /// 实时播报
  static List<LiveAlert> get liveAlerts => [
    LiveAlert(
      id: 'alert-1',
      message: '现在是12:30，附近有很多不错的拉面店，要不要找一家？',
      type: AlertType.meal,
      timestamp: DateTime.now(),
    ),
    LiveAlert(
      id: 'alert-2',
      message: '下午可能有阵雨，建议带上折叠伞出门',
      type: AlertType.weather,
      timestamp: DateTime.now().subtract(const Duration(minutes: 30)),
    ),
    LiveAlert(
      id: 'alert-3',
      message: '新宿御苑16:00停止入园，请注意时间安排',
      type: AlertType.closing,
      timestamp: DateTime.now().subtract(const Duration(hours: 1)),
    ),
    LiveAlert(
      id: 'alert-4',
      message: '山手线涩谷方向目前有5分钟延误',
      type: AlertType.traffic,
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    LiveAlert(
      id: 'alert-5',
      message: '已经走了15000步，记得休息一下！',
      type: AlertType.custom,
      timestamp: DateTime.now().subtract(const Duration(hours: 3)),
    ),
  ];

  /// 打卡点
  static const List<CheckinPoint> checkinPoints = [
    CheckinPoint(
      id: 'ck-1',
      name: '雷门',
      imageUrl: 'https://images.unsplash.com/photo-1583248369069-9d91f1640fe6?auto=format&fit=crop&w=200&q=80',
      checkedIn: true,
      badge: '🏮 文化探索者',
    ),
    CheckinPoint(
      id: 'ck-2',
      name: '涩谷十字路口',
      imageUrl: 'https://images.unsplash.com/photo-1542051812871-75f412670f43?auto=format&fit=crop&w=200&q=80',
      checkedIn: true,
      badge: '🌆 都市漫步者',
    ),
    CheckinPoint(
      id: 'ck-3',
      name: '东京塔',
      imageUrl: 'https://images.unsplash.com/photo-1536098561742-ca998e48cbcc?auto=format&fit=crop&w=200&q=80',
      checkedIn: false,
    ),
    CheckinPoint(
      id: 'ck-4',
      name: '新宿御苑',
      imageUrl: 'https://images.unsplash.com/photo-1480796927426-f609979314bd?auto=format&fit=crop&w=200&q=80',
      checkedIn: false,
    ),
    CheckinPoint(
      id: 'ck-5',
      name: '秋叶原',
      imageUrl: 'https://images.unsplash.com/photo-1570459027562-4a916cc60a26?auto=format&fit=crop&w=200&q=80',
      checkedIn: false,
    ),
    CheckinPoint(
      id: 'ck-6',
      name: '明治神宫',
      imageUrl: 'https://images.unsplash.com/photo-1551641506-ee5bf4cb45f1?auto=format&fit=crop&w=200&q=80',
      checkedIn: false,
    ),
  ];

  /// 今日任务完成情况
  static const int todayTaskTotal = 6;
  static const int todayTaskDone = 2;
}
