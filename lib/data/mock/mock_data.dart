import '../../core/model/activity.dart';
import '../../core/model/chat_message.dart';
import '../../core/model/memory.dart';
import '../../core/model/task.dart';
import '../../core/model/trip.dart';
import '../../core/model/trip_day.dart';

/// Mock 数据 - 东京之旅
class MockData {
  // 主行程ID
  static const String tripId = 'trip-tokyo-001';

  /// 出发倒计时基准日期：2026/05/28（启动时若 today=2026/05/18 则倒计时10天）
  static final DateTime _startDate = DateTime(2026, 5, 28);
  static final DateTime _endDate = DateTime(2026, 6, 1);

  /// 当前活跃行程
  static Trip get tokyoTrip => Trip(
        id: tripId,
        userId: 'user-emma',
        title: '日本 · 东京之旅',
        destination: '东京, 日本',
        coverImageUrl: _img('https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e?auto=format&fit=crop&w=800&q=80'),
        startDate: _startDate,
        endDate: _endDate,
        preferences: const ['文化探索', '美食', '拍照'],
        budgetMin: 8000,
        budgetMax: 12000,
        stage: TripStage.planning,
        days: tokyoDays,
        plannedTaskCount: 5,
        completedTaskCount: 3,
        memoryCount: 0,
        temperatureC: 20,
      );

  /// 行程5天
  static List<TripDay> get tokyoDays => [
        TripDay(
          id: 'day-1',
          tripId: tripId,
          dayNumber: 1,
          date: _startDate,
          title: '探索东京经典',
          subtitle: '抵达东京，体验都市魅力',
          coverImageUrl: _img('https://images.unsplash.com/photo-1542051812871-75f412670f43?auto=format&fit=crop&w=800&q=80'),
          activities: day1Activities,
        ),
        TripDay(
          id: 'day-2',
          tripId: tripId,
          dayNumber: 2,
          date: _startDate.add(const Duration(days: 1)),
          title: '原宿与表参道',
          subtitle: '潮流文化与购物天堂',
          coverImageUrl: _img('https://images.unsplash.com/photo-1570459027562-4a916cc60a26?auto=format&fit=crop&w=800&q=80'),
          activities: const [],
        ),
        TripDay(
          id: 'day-3',
          tripId: tripId,
          dayNumber: 3,
          date: _startDate.add(const Duration(days: 2)),
          title: '镰仓一日游',
          subtitle: '近郊古都漫步',
          coverImageUrl: _img('https://images.unsplash.com/photo-1480796927426-f609979314bd?auto=format&fit=crop&w=800&q=80'),
          activities: const [],
        ),
        TripDay(
          id: 'day-4',
          tripId: tripId,
          dayNumber: 4,
          date: _startDate.add(const Duration(days: 3)),
          title: '迪士尼乐园',
          subtitle: '梦幻王国一整天',
          coverImageUrl: _img('https://images.unsplash.com/photo-1542652694-40abf526446e?auto=format&fit=crop&w=800&q=80'),
          activities: const [],
        ),
        TripDay(
          id: 'day-5',
          tripId: tripId,
          dayNumber: 5,
          date: _endDate,
          title: '银座购物离别',
          subtitle: '最后一天血拼归程',
          coverImageUrl: _img('https://images.unsplash.com/photo-1503899036084-c55cdd92da26?auto=format&fit=crop&w=800&q=80'),
          activities: const [],
        ),
      ];

  /// Day 1 活动列表 - 与设计稿一致
  static List<Activity> get day1Activities => const [
        Activity(
          id: 'act-1-1',
          tripDayId: 'day-1',
          title: '抵达羽田机场',
          startTime: '09:00',
          type: ActivityType.transport,
          status: ActivityStatus.done,
        ),
        Activity(
          id: 'act-1-2',
          tripDayId: 'day-1',
          title: '浅草寺',
          subtitle: 'Asakusa Temple',
          startTime: '10:30',
          endTime: '12:30',
          type: ActivityType.scenic,
          status: ActivityStatus.ongoing,
          imageUrl: 'https://images.unsplash.com/photo-1583248369069-9d91f1640fe6?auto=format&fit=crop&w=600&q=80',
          address: '〒111-0032 东京都台东区浅草2丁目3-1',
          estimatedMinutes: 120,
        ),
        Activity(
          id: 'act-1-3',
          tripDayId: 'day-1',
          title: '午餐 (寿司)',
          startTime: '12:30',
          endTime: '13:30',
          type: ActivityType.food,
          status: ActivityStatus.upcoming,
        ),
        Activity(
          id: 'act-1-4',
          tripDayId: 'day-1',
          title: '涩谷十字路口',
          startTime: '14:30',
          type: ActivityType.scenic,
          status: ActivityStatus.upcoming,
        ),
        Activity(
          id: 'act-1-5',
          tripDayId: 'day-1',
          title: '东京塔夜景',
          startTime: '19:00',
          type: ActivityType.scenic,
          status: ActivityStatus.upcoming,
        ),
      ];

  /// 今日待办
  static const List<TripTask> tasks = [
    TripTask(
      id: 'task-1',
      tripId: tripId,
      title: '确认酒店入住信息',
      dueLabel: '今天 18:00 前',
      category: TaskCategory.hotel,
    ),
    TripTask(
      id: 'task-2',
      tripId: tripId,
      title: '兑换日元',
      dueLabel: '明天',
      category: TaskCategory.exchange,
    ),
    TripTask(
      id: 'task-3',
      tripId: tripId,
      title: '下载离线地图',
      dueLabel: '明天',
      category: TaskCategory.map,
    ),
  ];

  /// 灵感推荐
  static const List<Map<String, String>> inspirations = [
    {
      'title': '京都',
      'sub': '3天2晚',
      'image': 'https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e?auto=format&fit=crop&w=400&q=80',
    },
    {
      'title': '大阪',
      'sub': '4天3晚',
      'image': 'https://images.unsplash.com/photo-1590559899731-a382839cecdf?auto=format&fit=crop&w=400&q=80',
    },
    {
      'title': '北海道',
      'sub': '5天4晚',
      'image': 'https://images.unsplash.com/photo-1480796927426-f609979314bd?auto=format&fit=crop&w=400&q=80',
    },
  ];

  /// 旅行回忆
  static Memory get tokyoMemory => Memory(
        tripId: tripId,
        tripTitle: '东京之旅',
        coverImageUrl: _img('https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e?auto=format&fit=crop&w=800&q=80'),
        dateLabel: '5月20日 - 5月24日',
        totalDays: 5,
        totalNights: 4,
        photoCount: 48,
        placeCount: 12,
        walkingKm: 5.2,
        photoThumbnails: [
          _img('https://images.unsplash.com/photo-1542051812871-75f412670f43?auto=format&fit=crop&w=300&q=80'),
          _img('https://images.unsplash.com/photo-1536098561742-ca998e48cbcc?auto=format&fit=crop&w=300&q=80'),
          _img('https://images.unsplash.com/photo-1503899036084-c55cdd92da26?auto=format&fit=crop&w=300&q=80'),
          _img('https://images.unsplash.com/photo-1554807490-64234053d2d1?auto=format&fit=crop&w=300&q=80'),
        ],
      );

  /// 初始 AI 聊天消息
  static List<ChatMessage> get initialChatMessages => [
        ChatMessage(
          id: 'msg-user-1',
          sender: ChatSender.user,
          text: '附近有什么好吃的推荐？',
          createdAt: DateTime.now().subtract(const Duration(minutes: 1)),
        ),
        ChatMessage(
          id: 'msg-ai-1',
          sender: ChatSender.ai,
          text: '为您推荐这几家当地人很喜欢的餐厅：',
          leadingText: '为您推荐这几家当地人很喜欢的餐厅：',
          recommendations: const [
            ChatRecommendation(
              name: '寿司大 (Sushi Dai)',
              tags: '¥¥¥ · 寿司 · 步行 5 分钟',
              imageUrl: 'https://images.unsplash.com/photo-1579871494447-9811cf80d66c?auto=format&fit=crop&w=200&q=80',
            ),
            ChatRecommendation(
              name: '一兰拉面 (浅草店)',
              tags: '¥ · 拉面 · 步行 7 分钟',
              imageUrl: 'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?auto=format&fit=crop&w=200&q=80',
            ),
            ChatRecommendation(
              name: '天妇罗 大和',
              tags: '¥¥ · 天妇罗 · 步行 10 分钟',
              imageUrl: 'https://images.unsplash.com/photo-1615361200141-f45040f367be?auto=format&fit=crop&w=200&q=80',
            ),
          ],
          createdAt: DateTime.now(),
        ),
      ];

  static String _img(String url) => url;
}
