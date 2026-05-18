import '../../core/model/budget_item.dart';
import '../../core/model/expense_record.dart';
import '../../core/model/memory_timeline_entry.dart';

/// 回忆页 Mock 数据
class MockMemoryData {
  static final DateTime _day1 = DateTime(2026, 5, 28);

  /// Timeline 条目
  static List<MemoryTimelineEntry> get timelineEntries => [
    // Day 1
    MemoryTimelineEntry(id: 'tl-1', timestamp: _day1.add(const Duration(hours: 9)), type: TimelineEntryType.activity, title: '抵达成田机场', description: '顺利入境，购买JR Pass'),
    MemoryTimelineEntry(id: 'tl-2', timestamp: _day1.add(const Duration(hours: 10, minutes: 30)), type: TimelineEntryType.expense, title: 'Skyliner 特急票', amount: 2520, description: '成田→上野'),
    MemoryTimelineEntry(id: 'tl-3', timestamp: _day1.add(const Duration(hours: 13)), type: TimelineEntryType.photo, title: '酒店窗外的东京塔', imageUrl: 'https://images.unsplash.com/photo-1536098561742-ca998e48cbcc?auto=format&fit=crop&w=400&q=80'),
    MemoryTimelineEntry(id: 'tl-4', timestamp: _day1.add(const Duration(hours: 14, minutes: 30)), type: TimelineEntryType.expense, title: '一兰拉面', amount: 1290, description: '浅草店，加面免费'),
    MemoryTimelineEntry(id: 'tl-5', timestamp: _day1.add(const Duration(hours: 16)), type: TimelineEntryType.photo, title: '雷门大灯笼', imageUrl: 'https://images.unsplash.com/photo-1583248369069-9d91f1640fe6?auto=format&fit=crop&w=400&q=80', description: '人超多但还是拍到了！'),
    // Day 2
    MemoryTimelineEntry(id: 'tl-6', timestamp: _day1.add(const Duration(days: 1, hours: 8)), type: TimelineEntryType.note, title: '今天的计划', description: '原宿→表参道→涩谷，主打一个潮流'),
    MemoryTimelineEntry(id: 'tl-7', timestamp: _day1.add(const Duration(days: 1, hours: 10)), type: TimelineEntryType.photo, title: '竹下通', imageUrl: 'https://images.unsplash.com/photo-1570459027562-4a916cc60a26?auto=format&fit=crop&w=400&q=80'),
    MemoryTimelineEntry(id: 'tl-8', timestamp: _day1.add(const Duration(days: 1, hours: 12)), type: TimelineEntryType.expense, title: '表参道午餐', amount: 1800),
    MemoryTimelineEntry(id: 'tl-9', timestamp: _day1.add(const Duration(days: 1, hours: 15)), type: TimelineEntryType.photo, title: '涩谷十字路口', imageUrl: 'https://images.unsplash.com/photo-1542051812871-75f412670f43?auto=format&fit=crop&w=400&q=80', description: '从Shibuya Sky俯瞰'),
    MemoryTimelineEntry(id: 'tl-10', timestamp: _day1.add(const Duration(days: 1, hours: 18)), type: TimelineEntryType.expense, title: 'Shibuya Sky门票', amount: 2000),
    // Day 3
    MemoryTimelineEntry(id: 'tl-11', timestamp: _day1.add(const Duration(days: 2, hours: 9)), type: TimelineEntryType.activity, title: '镰仓出发', description: 'JR横须贺线，约1小时'),
    MemoryTimelineEntry(id: 'tl-12', timestamp: _day1.add(const Duration(days: 2, hours: 11)), type: TimelineEntryType.photo, title: '镰仓大佛', imageUrl: 'https://images.unsplash.com/photo-1480796927426-f609979314bd?auto=format&fit=crop&w=400&q=80'),
    MemoryTimelineEntry(id: 'tl-13', timestamp: _day1.add(const Duration(days: 2, hours: 14)), type: TimelineEntryType.expense, title: '江之电一日券', amount: 800),
    MemoryTimelineEntry(id: 'tl-14', timestamp: _day1.add(const Duration(days: 2, hours: 16)), type: TimelineEntryType.note, title: '突然下雨', description: '在小町通的咖啡店躲雨，意外发现很好喝的抹茶'),
    MemoryTimelineEntry(id: 'tl-15', timestamp: _day1.add(const Duration(days: 2, hours: 17)), type: TimelineEntryType.expense, title: '抹茶甜品套餐', amount: 1200),
  ];

  /// 花费记录
  static List<ExpenseRecord> get expenseRecords => [
    ExpenseRecord(id: 'exp-1', title: 'Skyliner 特急票', category: BudgetCategory.transport, amount: 2520, date: _day1),
    ExpenseRecord(id: 'exp-2', title: '酒店（5晚）', category: BudgetCategory.accommodation, amount: 45000, date: _day1),
    ExpenseRecord(id: 'exp-3', title: '一兰拉面', category: BudgetCategory.food, amount: 1290, date: _day1),
    ExpenseRecord(id: 'exp-4', title: '浅草寺周边小吃', category: BudgetCategory.food, amount: 800, date: _day1),
    ExpenseRecord(id: 'exp-5', title: '表参道午餐', category: BudgetCategory.food, amount: 1800, date: _day1.add(const Duration(days: 1))),
    ExpenseRecord(id: 'exp-6', title: 'Shibuya Sky门票', category: BudgetCategory.tickets, amount: 2000, date: _day1.add(const Duration(days: 1))),
    ExpenseRecord(id: 'exp-7', title: '涩谷购物', category: BudgetCategory.shopping, amount: 8500, date: _day1.add(const Duration(days: 1))),
    ExpenseRecord(id: 'exp-8', title: '晚餐烧肉', category: BudgetCategory.food, amount: 4500, date: _day1.add(const Duration(days: 1))),
    ExpenseRecord(id: 'exp-9', title: '江之电一日券', category: BudgetCategory.transport, amount: 800, date: _day1.add(const Duration(days: 2))),
    ExpenseRecord(id: 'exp-10', title: '镰仓大佛门票', category: BudgetCategory.tickets, amount: 300, date: _day1.add(const Duration(days: 2))),
    ExpenseRecord(id: 'exp-11', title: '镰仓午餐', category: BudgetCategory.food, amount: 1500, date: _day1.add(const Duration(days: 2))),
    ExpenseRecord(id: 'exp-12', title: '抹茶甜品', category: BudgetCategory.food, amount: 1200, date: _day1.add(const Duration(days: 2))),
    ExpenseRecord(id: 'exp-13', title: '迪士尼门票', category: BudgetCategory.tickets, amount: 9400, date: _day1.add(const Duration(days: 3))),
    ExpenseRecord(id: 'exp-14', title: '迪士尼餐饮', category: BudgetCategory.food, amount: 3500, date: _day1.add(const Duration(days: 3))),
    ExpenseRecord(id: 'exp-15', title: '迪士尼纪念品', category: BudgetCategory.shopping, amount: 5200, date: _day1.add(const Duration(days: 3))),
    ExpenseRecord(id: 'exp-16', title: '东京塔门票', category: BudgetCategory.tickets, amount: 1200, date: _day1.add(const Duration(days: 4))),
    ExpenseRecord(id: 'exp-17', title: '秋叶原购物', category: BudgetCategory.shopping, amount: 12000, date: _day1.add(const Duration(days: 4))),
    ExpenseRecord(id: 'exp-18', title: '寿司大', category: BudgetCategory.food, amount: 3800, date: _day1.add(const Duration(days: 4))),
    ExpenseRecord(id: 'exp-19', title: '地铁/JR交通', category: BudgetCategory.transport, amount: 5600, date: _day1.add(const Duration(days: 4))),
    ExpenseRecord(id: 'exp-20', title: '机场大巴', category: BudgetCategory.transport, amount: 1200, date: _day1.add(const Duration(days: 4))),
  ];

  /// 地图轨迹坐标（东京区域）
  static const List<({double lat, double lng})> mapTrajectory = [
    (lat: 35.7148, lng: 139.7967),  // 浅草寺
    (lat: 35.6762, lng: 139.6503),  // 原宿
    (lat: 35.6595, lng: 139.7004),  // 涩谷
    (lat: 35.6852, lng: 139.7103),  // 新宿御苑
    (lat: 35.6764, lng: 139.6993),  // 明治神宫
    (lat: 35.3192, lng: 139.5467),  // �的仓
    (lat: 35.6329, lng: 139.8804),  // 迪士尼
    (lat: 35.6586, lng: 139.7454),  // 东京塔
    (lat: 35.7022, lng: 139.7745),  // 秋叶原
  ];
}
