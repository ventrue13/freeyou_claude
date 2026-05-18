/// 打卡点
class CheckinPoint {
  final String id;
  final String name;
  final String imageUrl;
  final bool checkedIn;
  final DateTime? checkedAt;
  final String? badge;

  const CheckinPoint({
    required this.id,
    required this.name,
    required this.imageUrl,
    this.checkedIn = false,
    this.checkedAt,
    this.badge,
  });

  CheckinPoint copyWith({bool? checkedIn, DateTime? checkedAt}) {
    return CheckinPoint(
      id: id,
      name: name,
      imageUrl: imageUrl,
      checkedIn: checkedIn ?? this.checkedIn,
      checkedAt: checkedAt ?? this.checkedAt,
      badge: badge,
    );
  }
}
