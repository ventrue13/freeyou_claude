import '../../core/model/passport_stamp.dart';

/// 赛博护照 Mock 数据
class MockPassportData {
  static const String passportNumber = 'TP-2026-001';
  static const String holderName = '旅伴用户';
  static final DateTime issueDate = DateTime(2026, 1, 1);

  static final List<PassportStamp> stamps = [
    PassportStamp(
      id: 'stamp-001',
      spotName: '浅草寺',
      city: '东京',
      country: '日本',
      checkInTime: DateTime(2026, 5, 20, 10, 30),
      note: '雷门的大灯笼太震撼了！',
      photoUrl: 'https://images.unsplash.com/photo-1583248369069-9d91f1640fe6?auto=format&fit=crop&w=400&q=80',
    ),
    PassportStamp(
      id: 'stamp-002',
      spotName: '东京塔',
      city: '东京',
      country: '日本',
      checkInTime: DateTime(2026, 5, 20, 18, 0),
      note: '夜景绝美，推荐日落时分来',
      photoUrl: 'https://images.unsplash.com/photo-1536098561742-ca998e48cbcc?auto=format&fit=crop&w=400&q=80',
    ),
    PassportStamp(
      id: 'stamp-003',
      spotName: '涩谷十字路口',
      city: '东京',
      country: '日本',
      checkInTime: DateTime(2026, 5, 21, 14, 15),
      note: '世界上最繁忙的路口',
    ),
    PassportStamp(
      id: 'stamp-004',
      spotName: '伏见稻荷大社',
      city: '京都',
      country: '日本',
      checkInTime: DateTime(2026, 5, 22, 9, 0),
      note: '千本鸟居拍照太出片了',
      photoUrl: 'https://images.unsplash.com/photo-1478436127897-769e1b3f0f36?auto=format&fit=crop&w=400&q=80',
    ),
    PassportStamp(
      id: 'stamp-005',
      spotName: '清水寺',
      city: '京都',
      country: '日本',
      checkInTime: DateTime(2026, 5, 22, 15, 30),
      note: '俯瞰京都全景',
    ),
    PassportStamp(
      id: 'stamp-006',
      spotName: '埃菲尔铁塔',
      city: '巴黎',
      country: '法国',
      checkInTime: DateTime(2026, 3, 15, 16, 0),
      note: '浪漫之都的地标',
      photoUrl: 'https://images.unsplash.com/photo-1502602898657-3e91760cbb34?auto=format&fit=crop&w=400&q=80',
    ),
  ];

  static final List<AchievementBadge> badges = [
    AchievementBadge(
      id: 'badge-sunrise',
      name: '日出猎人',
      description: '在3个不同地点看过日出',
      icon: '🌅',
      unlocked: true,
      unlockedAt: DateTime(2026, 5, 22),
      progress: 3,
      target: 3,
    ),
    AchievementBadge(
      id: 'badge-foodie',
      name: '美食家',
      description: '打卡10家当地特色餐厅',
      icon: '🍜',
      unlocked: true,
      unlockedAt: DateTime(2026, 5, 21),
      progress: 12,
      target: 10,
    ),
    AchievementBadge(
      id: 'badge-photographer',
      name: '摄影师',
      description: '在5个景点上传打卡照片',
      icon: '📸',
      unlocked: true,
      unlockedAt: DateTime(2026, 5, 22),
      progress: 5,
      target: 5,
    ),
    AchievementBadge(
      id: 'badge-flyer',
      name: '飞行达人',
      description: '到访3个不同国家',
      icon: '✈️',
      unlocked: true,
      unlockedAt: DateTime(2026, 3, 15),
      progress: 3,
      target: 3,
    ),
    AchievementBadge(
      id: 'badge-explorer',
      name: '百景探索者',
      description: '打卡100个景点',
      icon: '🗾',
      unlocked: false,
      progress: 6,
      target: 100,
    ),
    AchievementBadge(
      id: 'badge-social',
      name: '社交达人',
      description: '分享10次旅行海报',
      icon: '📱',
      unlocked: false,
      progress: 3,
      target: 10,
    ),
    AchievementBadge(
      id: 'badge-budget',
      name: '精打细算',
      description: '3次旅行控制在预算内',
      icon: '💰',
      unlocked: false,
      progress: 1,
      target: 3,
    ),
    AchievementBadge(
      id: 'badge-nightowl',
      name: '夜行者',
      description: '在5个城市体验夜生活',
      icon: '🌙',
      unlocked: false,
      progress: 2,
      target: 5,
    ),
  ];

  static PassportStats get stats {
    final countries = stamps.map((s) => s.country).toSet().toList();
    final cities = stamps.map((s) => s.city).toSet().toList();
    final unlockedBadges = badges.where((b) => b.unlocked).length;

    return PassportStats(
      totalCountries: countries.length,
      totalCities: cities.length,
      totalStamps: stamps.length,
      totalBadges: unlockedBadges,
      visitedCountries: countries,
    );
  }
}
