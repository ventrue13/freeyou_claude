import '../../core/model/budget_item.dart';
import '../../core/model/checklist_item.dart';
import '../../core/model/scenic_spot.dart';
import '../../core/model/weather_day.dart';

/// 规划页 Mock 数据
class MockPlanData {
  static final DateTime _startDate = DateTime(2026, 5, 28);

  /// 景点推荐
  static const List<ScenicSpot> scenicSpots = [
    ScenicSpot(
      id: 'spot-1',
      name: '浅草寺',
      imageUrl: 'https://images.unsplash.com/photo-1583248369069-9d91f1640fe6?auto=format&fit=crop&w=400&q=80',
      description: '东京最古老的寺庙，雷门大灯笼是标志性打卡点',
      recommendedMinutes: 90,
      bestPhotoSpot: '雷门正面 · 清晨7点前人少',
      reservationRequired: false,
      ticketPrice: null,
      pitfallGuide: '仲见世通商店街10点后非常拥挤，建议早起前往。周边人力车价格偏高，可以不坐。',
      weatherNote: '雨天地面湿滑，注意穿防滑鞋',
      tags: ['文化', '拍照', '免费'],
    ),
    ScenicSpot(
      id: 'spot-2',
      name: '涩谷十字路口',
      imageUrl: 'https://images.unsplash.com/photo-1542051812871-75f412670f43?auto=format&fit=crop&w=400&q=80',
      description: '世界最繁忙的十字路口，感受东京都市脉搏',
      recommendedMinutes: 30,
      bestPhotoSpot: 'Shibuya Sky 展望台 · 日落时分',
      reservationRequired: true,
      ticketPrice: 2000,
      pitfallGuide: 'Shibuya Sky需提前网上预约，现场排队可能1小时以上。MAGNET楼顶免费观景台也不错。',
      weatherNote: null,
      tags: ['都市', '拍照', '地标'],
    ),
    ScenicSpot(
      id: 'spot-3',
      name: '秋叶原电器街',
      imageUrl: 'https://images.unsplash.com/photo-1570459027562-4a916cc60a26?auto=format&fit=crop&w=400&q=80',
      description: '动漫、电子产品和宅文化的圣地',
      recommendedMinutes: 180,
      bestPhotoSpot: '中央通 · 周日步行者天国时段',
      reservationRequired: false,
      ticketPrice: null,
      pitfallGuide: '部分店铺不允许拍照，购买电子产品注意电压制式（日本100V）。免税需护照。',
      weatherNote: null,
      tags: ['购物', '动漫', '免费'],
    ),
    ScenicSpot(
      id: 'spot-4',
      name: '新宿御苑',
      imageUrl: 'https://images.unsplash.com/photo-1480796927426-f609979314bd?auto=format&fit=crop&w=400&q=80',
      description: '东京最美的庭园之一，融合日式、英式、法式园林',
      recommendedMinutes: 120,
      bestPhotoSpot: '日本庭园区 · 春季樱花/秋季红叶',
      reservationRequired: false,
      ticketPrice: 500,
      pitfallGuide: '禁止携带酒类入园，周一休园（遇节假日顺延）。16:00停止入园。',
      weatherNote: '晴天适合野餐，带防晒和饮用水',
      tags: ['自然', '拍照', '休闲'],
    ),
    ScenicSpot(
      id: 'spot-5',
      name: '明治神宫',
      imageUrl: 'https://images.unsplash.com/photo-1551641506-ee5bf4cb45f1?auto=format&fit=crop&w=400&q=80',
      description: '东京市中心的神圣森林，供奉明治天皇',
      recommendedMinutes: 60,
      bestPhotoSpot: '大�的鸟居 · 参道林荫',
      reservationRequired: false,
      ticketPrice: null,
      pitfallGuide: '参拜前需在手水舍净手，正殿前不要站在正中间（那是神走的路）。',
      weatherNote: '林荫道夏天凉爽，但蚊虫较多',
      tags: ['文化', '自然', '免费'],
    ),
    ScenicSpot(
      id: 'spot-6',
      name: '东京塔',
      imageUrl: 'https://images.unsplash.com/photo-1536098561742-ca998e48cbcc?auto=format&fit=crop&w=400&q=80',
      description: '333米高的红色铁塔，东京经典地标',
      recommendedMinutes: 90,
      bestPhotoSpot: '芝公园4号地 · 夜景最佳',
      reservationRequired: false,
      ticketPrice: 1200,
      pitfallGuide: '主展望台和顶层展望台分开售票。晚上比白天人少，夜景更美。',
      weatherNote: '大风天气顶层可能关闭',
      tags: ['地标', '夜景', '观景'],
    ),
  ];

  /// 行前 CheckList
  static const List<ChecklistItem> checklistItems = [
    // Critical
    ChecklistItem(id: 'cl-1', title: '护照（有效期6个月以上）', category: ChecklistCategory.documents, priority: ChecklistPriority.critical, note: '复印件也带一份'),
    ChecklistItem(id: 'cl-2', title: '日本签证', category: ChecklistCategory.documents, priority: ChecklistPriority.critical),
    ChecklistItem(id: 'cl-3', title: '机票确认单', category: ChecklistCategory.documents, priority: ChecklistPriority.critical),
    ChecklistItem(id: 'cl-4', title: '酒店预订确认', category: ChecklistCategory.documents, priority: ChecklistPriority.critical),
    // Important
    ChecklistItem(id: 'cl-5', title: 'JR Pass（7日券）', category: ChecklistCategory.documents, priority: ChecklistPriority.important, note: '提前在国内购买兑换券'),
    ChecklistItem(id: 'cl-6', title: '日本转换插头', category: ChecklistCategory.electronics, priority: ChecklistPriority.important, note: '日本为A型双扁插'),
    ChecklistItem(id: 'cl-7', title: 'eSIM / WiFi蛋', category: ChecklistCategory.electronics, priority: ChecklistPriority.important, note: '建议eSIM，到达即用'),
    ChecklistItem(id: 'cl-8', title: '日元现金', category: ChecklistCategory.money, priority: ChecklistPriority.important, note: '建议3-5万日元，很多小店不收卡'),
    ChecklistItem(id: 'cl-9', title: '充电宝 + 数据线', category: ChecklistCategory.electronics, priority: ChecklistPriority.important),
    // Optional
    ChecklistItem(id: 'cl-10', title: '常用药品（肠胃/感冒/创可贴）', category: ChecklistCategory.medicine, priority: ChecklistPriority.optional),
    ChecklistItem(id: 'cl-11', title: '折叠伞', category: ChecklistCategory.clothing, priority: ChecklistPriority.optional, note: '5月东京多雨'),
    ChecklistItem(id: 'cl-12', title: '舒适步行鞋', category: ChecklistCategory.clothing, priority: ChecklistPriority.optional, note: '日均步行2万步+'),
  ];

  /// 预算分配
  static const BudgetPlan budgetPlan = BudgetPlan(
    tripId: 'trip-tokyo-001',
    totalBudget: 10000,
    items: [
      BudgetItem(category: BudgetCategory.transport, amount: 2500, spent: 2200),
      BudgetItem(category: BudgetCategory.accommodation, amount: 3000, spent: 2800),
      BudgetItem(category: BudgetCategory.food, amount: 2000, spent: 2400),
      BudgetItem(category: BudgetCategory.tickets, amount: 800, spent: 650),
      BudgetItem(category: BudgetCategory.shopping, amount: 1200, spent: 1500),
      BudgetItem(category: BudgetCategory.emergency, amount: 500, spent: 100),
    ],
  );

  /// 5天天气预报
  static List<WeatherDay> get weatherForecast => [
    WeatherDay(date: _startDate, condition: '晴', tempHigh: 26, tempLow: 18, outfitTip: '短袖+薄外套，防晒必备', alerts: ['涂防晒霜']),
    WeatherDay(date: _startDate.add(const Duration(days: 1)), condition: '多云', tempHigh: 24, tempLow: 17, outfitTip: '长袖T恤+轻薄外套', alerts: []),
    WeatherDay(date: _startDate.add(const Duration(days: 2)), condition: '小雨', tempHigh: 21, tempLow: 16, outfitTip: '防水外套+长裤，带伞', alerts: ['带折叠伞', '穿防滑鞋']),
    WeatherDay(date: _startDate.add(const Duration(days: 3)), condition: '多云', tempHigh: 23, tempLow: 17, outfitTip: '舒适休闲装', alerts: []),
    WeatherDay(date: _startDate.add(const Duration(days: 4)), condition: '晴', tempHigh: 27, tempLow: 19, outfitTip: '短袖+短裤，注意补水', alerts: ['多喝水', '涂防晒霜']),
  ];
}
