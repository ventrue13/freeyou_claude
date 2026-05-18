import 'activity.dart';

/// 行程中的某一天
class TripDay {
  final String id;
  final String tripId;
  final int dayNumber;          // 第N天
  final DateTime date;
  final String title;           // "探索东京经典"
  final String subtitle;        // "抵达东京，体验都市魅力"
  final String? coverImageUrl;
  final List<Activity> activities;

  const TripDay({
    required this.id,
    required this.tripId,
    required this.dayNumber,
    required this.date,
    required this.title,
    required this.subtitle,
    this.coverImageUrl,
    this.activities = const [],
  });
}
