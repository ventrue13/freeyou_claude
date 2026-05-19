import '../../core/model/travel_broadcast.dart';

/// 实时播报 Mock 数据
class MockBroadcastData {
  static final DateTime _now = DateTime.now();

  static List<TravelBroadcast> get broadcasts => [
    // 饭点提醒
    TravelBroadcast(
      id: 'bc-001',
      type: BroadcastType.mealTime,
      title: '午餐时间到了',
      message: '附近有高评分餐厅「一兰拉面」，步行3分钟可达。要现在去吗？',
      triggerTime: _now.subtract(const Duration(minutes: 5)),
      priority: BroadcastPriority.normal,
    ),
    // 天气预警
    TravelBroadcast(
      id: 'bc-002',
      type: BroadcastType.weatherAlert,
      title: '东京即将下雨',
      message: '预计30分钟后开始降雨，记得带伞☔。附近便利店可购买。',
      triggerTime: _now.subtract(const Duration(minutes: 15)),
      priority: BroadcastPriority.high,
    ),
    // 闭园提醒
    TravelBroadcast(
      id: 'bc-003',
      type: BroadcastType.closingSoon,
      title: '浅草寺即将闭园',
      message: '浅草寺还有1小时闭园（17:00关门），当前排队约15分钟。',
      triggerTime: _now.subtract(const Duration(minutes: 30)),
      priority: BroadcastPriority.high,
    ),
    // 位置触发
    TravelBroadcast(
      id: 'bc-004',
      type: BroadcastType.locationTrigger,
      title: '您已到达浅草寺',
      message: '开始语音讲解？了解这座东京最古老寺庙的千年历史。',
      triggerTime: _now.subtract(const Duration(hours: 2)),
      isRead: true,
      priority: BroadcastPriority.normal,
    ),
    // 行程提醒
    TravelBroadcast(
      id: 'bc-005',
      type: BroadcastType.scheduleReminder,
      title: '下一站：涩谷十字路口',
      message: '距离下一景点约15分钟地铁，建议14:30出发。',
      triggerTime: _now.subtract(const Duration(hours: 1)),
      isRead: true,
      priority: BroadcastPriority.normal,
    ),
    // 安全提示
    TravelBroadcast(
      id: 'bc-006',
      type: BroadcastType.safetyTip,
      title: '夜间出行提醒',
      message: '已入夜，建议走主路回酒店。新宿歌舞伎町区域注意随身物品。',
      triggerTime: _now.subtract(const Duration(hours: 3)),
      priority: BroadcastPriority.normal,
    ),
    // 另一个饭点
    TravelBroadcast(
      id: 'bc-007',
      type: BroadcastType.mealTime,
      title: '晚餐推荐',
      message: '附近「鸟贵族」居酒屋评分4.5，人均¥2000。需要预订吗？',
      triggerTime: _now.subtract(const Duration(hours: 4)),
      isRead: true,
      priority: BroadcastPriority.low,
    ),
  ];

  /// 未读数量
  static int get unreadCount => broadcasts.where((b) => !b.isRead).length;
}
