import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/model/expense_record.dart';
import '../../core/model/memory_timeline_entry.dart';
import '../mock/mock_memory_data.dart';

/// 回忆 Timeline
final memoryTimelineProvider = Provider<List<MemoryTimelineEntry>>((ref) {
  return MockMemoryData.timelineEntries;
});

/// 花费记录
final expenseRecordsProvider = Provider<List<ExpenseRecord>>((ref) {
  return MockMemoryData.expenseRecords;
});

/// 地图轨迹
final mapTrajectoryProvider = Provider<List<({double lat, double lng})>>((ref) {
  return MockMemoryData.mapTrajectory;
});
