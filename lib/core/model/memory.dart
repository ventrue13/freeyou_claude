/// 旅行回忆
class Memory {
  final String tripId;
  final String tripTitle;       // 东京之旅
  final String coverImageUrl;
  final String dateLabel;       // 5月20日 - 5月24日
  final int totalDays;
  final int totalNights;
  final int photoCount;
  final int placeCount;
  final double walkingKm;
  final List<String> photoThumbnails;

  const Memory({
    required this.tripId,
    required this.tripTitle,
    required this.coverImageUrl,
    required this.dateLabel,
    required this.totalDays,
    required this.totalNights,
    required this.photoCount,
    required this.placeCount,
    required this.walkingKm,
    this.photoThumbnails = const [],
  });
}
