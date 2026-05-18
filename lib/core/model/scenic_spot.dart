/// 景点推荐卡片数据模型
class ScenicSpot {
  final String id;
  final String name;
  final String imageUrl;
  final String? description;
  final int recommendedMinutes;
  final String? bestPhotoSpot;
  final bool reservationRequired;
  final double? ticketPrice;
  final String? pitfallGuide;
  final String? weatherNote;
  final List<String> tags;

  const ScenicSpot({
    required this.id,
    required this.name,
    required this.imageUrl,
    this.description,
    required this.recommendedMinutes,
    this.bestPhotoSpot,
    this.reservationRequired = false,
    this.ticketPrice,
    this.pitfallGuide,
    this.weatherNote,
    this.tags = const [],
  });

  bool get isFree => ticketPrice == null || ticketPrice == 0;
}
