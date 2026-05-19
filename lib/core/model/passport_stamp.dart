/// 赛博护照 - 打卡印章
class PassportStamp {
  final String id;
  final String spotName;
  final String city;
  final String country;
  final DateTime checkInTime;
  final String? note;
  final String? photoUrl;
  final double? latitude;
  final double? longitude;

  const PassportStamp({
    required this.id,
    required this.spotName,
    required this.city,
    required this.country,
    required this.checkInTime,
    this.note,
    this.photoUrl,
    this.latitude,
    this.longitude,
  });
}

/// 成就徽章
class AchievementBadge {
  final String id;
  final String name;
  final String description;
  final String icon;
  final bool unlocked;
  final DateTime? unlockedAt;
  final int progress;
  final int target;

  const AchievementBadge({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    this.unlocked = false,
    this.unlockedAt,
    this.progress = 0,
    this.target = 1,
  });

  double get progressPercent => progress / target;
}

/// 护照统计
class PassportStats {
  final int totalCountries;
  final int totalCities;
  final int totalStamps;
  final int totalBadges;
  final List<String> visitedCountries;

  const PassportStats({
    required this.totalCountries,
    required this.totalCities,
    required this.totalStamps,
    required this.totalBadges,
    required this.visitedCountries,
  });
}
