/// 回忆 Timeline 条目类型
enum TimelineEntryType { photo, activity, expense, note }

/// 回忆 Timeline 条目
class MemoryTimelineEntry {
  final String id;
  final DateTime timestamp;
  final TimelineEntryType type;
  final String title;
  final String? imageUrl;
  final String? description;
  final double? amount;

  const MemoryTimelineEntry({
    required this.id,
    required this.timestamp,
    required this.type,
    required this.title,
    this.imageUrl,
    this.description,
    this.amount,
  });
}
