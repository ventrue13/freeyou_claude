import '../../core/model/checklist_item.dart';

/// 智能 CheckList 推荐数据
/// 根据目的地自动推荐所需物品
class SmartChecklistData {
  /// 目的地 → 推荐物品映射
  static final Map<String, List<SmartChecklistSuggestion>> _destinationMap = {
    '日本': _japanSuggestions,
    '东京': _japanSuggestions,
    '大阪': _japanSuggestions,
    '京都': _japanSuggestions,
    '泰国': _thailandSuggestions,
    '曼谷': _thailandSuggestions,
    '普吉岛': _thailandSuggestions,
    '法国': _franceSuggestions,
    '巴黎': _franceSuggestions,
    '希腊': _greeceSuggestions,
    '圣托里尼': _greeceSuggestions,
    '意大利': _italySuggestions,
    '罗马': _italySuggestions,
    '美国': _usaSuggestions,
    '纽约': _usaSuggestions,
    '英国': _ukSuggestions,
    '伦敦': _ukSuggestions,
    '韩国': _koreaSuggestions,
    '首尔': _koreaSuggestions,
    '新加坡': _singaporeSuggestions,
    '马来西亚': _malaysiaSuggestions,
    '巴厘岛': _indonesiaSuggestions,
    '印度尼西亚': _indonesiaSuggestions,
  };

  /// 日本
  static final List<SmartChecklistSuggestion> _japanSuggestions = [
    SmartChecklistSuggestion(
      title: '护照（有效期6个月以上）',
      category: ChecklistCategory.documents,
      priority: ChecklistPriority.critical,
      note: '复印件也带一份',
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '日本签证',
      category: ChecklistCategory.documents,
      priority: ChecklistPriority.critical,
      note: '单次/多次旅游签',
      leadTimeDays: 14,
    ),
    SmartChecklistSuggestion(
      title: 'JR Pass（7日券）',
      category: ChecklistCategory.documents,
      priority: ChecklistPriority.important,
      note: '提前在国内购买兑换券，到日本后兑换',
      leadTimeDays: 7,
    ),
    SmartChecklistSuggestion(
      title: '日本eSIM卡',
      category: ChecklistCategory.electronics,
      priority: ChecklistPriority.important,
      note: '建议提前购买，到达即用',
      leadTimeDays: 3,
    ),
    SmartChecklistSuggestion(
      title: '日本转换插头（A型双扁插）',
      category: ChecklistCategory.electronics,
      priority: ChecklistPriority.important,
      note: '日本电压100V，两孔扁型',
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '日元现金',
      category: ChecklistCategory.money,
      priority: ChecklistPriority.important,
      note: '建议3-5万日元，很多小店只收现金',
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: 'Suica / Pasmo交通卡',
      category: ChecklistCategory.documents,
      priority: ChecklistPriority.important,
      note: '可提前在手机上添加电子卡',
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '旅行保险',
      category: ChecklistCategory.documents,
      priority: ChecklistPriority.important,
      note: '含医疗和延误保障',
      leadTimeDays: 3,
    ),
    SmartChecklistSuggestion(
      title: '折叠伞',
      category: ChecklistCategory.clothing,
      priority: ChecklistPriority.optional,
      note: '日本多雨，便利店也有卖',
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '舒适步行鞋',
      category: ChecklistCategory.clothing,
      priority: ChecklistPriority.optional,
      note: '日均步行2万步+',
      leadTimeDays: null,
    ),
  ];

  /// 泰国
  static final List<SmartChecklistSuggestion> _thailandSuggestions = [
    SmartChecklistSuggestion(
      title: '护照（有效期6个月以上）',
      category: ChecklistCategory.documents,
      priority: ChecklistPriority.critical,
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '泰国签证 / 落地签',
      category: ChecklistCategory.documents,
      priority: ChecklistPriority.critical,
      note: '免签国家可落地签，建议提前确认政策',
      leadTimeDays: 7,
    ),
    SmartChecklistSuggestion(
      title: '泰铢现金',
      category: ChecklistCategory.money,
      priority: ChecklistPriority.important,
      note: '建议2-3万泰铢',
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '泰国eSIM / 电话卡',
      category: ChecklistCategory.electronics,
      priority: ChecklistPriority.important,
      leadTimeDays: 3,
    ),
    SmartChecklistSuggestion(
      title: '防晒霜（高倍数）',
      category: ChecklistCategory.clothing,
      priority: ChecklistPriority.important,
      note: '热带阳光强烈',
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '防蚊液',
      category: ChecklistCategory.medicine,
      priority: ChecklistPriority.important,
      note: '热带蚊虫多',
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '轻便夏装',
      category: ChecklistCategory.clothing,
      priority: ChecklistPriority.optional,
      note: '全年炎热，轻薄透气为主',
      leadTimeDays: null,
    ),
  ];

  /// 法国
  static final List<SmartChecklistSuggestion> _franceSuggestions = [
    SmartChecklistSuggestion(
      title: '护照（有效期6个月以上）',
      category: ChecklistCategory.documents,
      priority: ChecklistPriority.critical,
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '申根签证',
      category: ChecklistCategory.documents,
      priority: ChecklistPriority.critical,
      note: '需提前向法国领事馆申请',
      leadTimeDays: 30,
    ),
    SmartChecklistSuggestion(
      title: '欧元现金',
      category: ChecklistCategory.money,
      priority: ChecklistPriority.important,
      note: '建议300-500欧元',
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '欧洲转换插头（C/E型）',
      category: ChecklistCategory.electronics,
      priority: ChecklistPriority.important,
      note: '法国为两圆孔插头，电压230V',
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '欧洲电话卡 / eSIM',
      category: ChecklistCategory.electronics,
      priority: ChecklistPriority.important,
      leadTimeDays: 3,
    ),
    SmartChecklistSuggestion(
      title: '卢浮宫门票预约',
      category: ChecklistCategory.documents,
      priority: ChecklistPriority.important,
      note: '热门景点需提前网上预约',
      leadTimeDays: 14,
    ),
  ];

  /// 希腊
  static final List<SmartChecklistSuggestion> _greeceSuggestions = [
    SmartChecklistSuggestion(
      title: '护照（有效期6个月以上）',
      category: ChecklistCategory.documents,
      priority: ChecklistPriority.critical,
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '申根签证',
      category: ChecklistCategory.documents,
      priority: ChecklistPriority.critical,
      leadTimeDays: 30,
    ),
    SmartChecklistSuggestion(
      title: '欧元现金',
      category: ChecklistCategory.money,
      priority: ChecklistPriority.important,
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '欧洲转换插头（C型）',
      category: ChecklistCategory.electronics,
      priority: ChecklistPriority.important,
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '泳衣 & 沙滩装备',
      category: ChecklistCategory.clothing,
      priority: ChecklistPriority.important,
      note: '圣托里尼海滩必备',
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '高倍数防晒霜',
      category: ChecklistCategory.clothing,
      priority: ChecklistPriority.important,
      note: '地中海阳光强烈',
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '晕船药',
      category: ChecklistCategory.medicine,
      priority: ChecklistPriority.optional,
      note: '岛屿间乘船可能晕船',
      leadTimeDays: null,
    ),
  ];

  /// 意大利
  static final List<SmartChecklistSuggestion> _italySuggestions = [
    SmartChecklistSuggestion(
      title: '护照（有效期6个月以上）',
      category: ChecklistCategory.documents,
      priority: ChecklistPriority.critical,
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '申根签证',
      category: ChecklistCategory.documents,
      priority: ChecklistPriority.critical,
      leadTimeDays: 30,
    ),
    SmartChecklistSuggestion(
      title: '欧元现金',
      category: ChecklistCategory.money,
      priority: ChecklistPriority.important,
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '欧洲转换插头（C/L型）',
      category: ChecklistCategory.electronics,
      priority: ChecklistPriority.important,
      note: '意大利为三圆孔插头',
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '罗马斗兽场门票预约',
      category: ChecklistCategory.documents,
      priority: ChecklistPriority.important,
      note: '必须提前网上预约',
      leadTimeDays: 14,
    ),
    SmartChecklistSuggestion(
      title: '梵蒂冈博物馆预约',
      category: ChecklistCategory.documents,
      priority: ChecklistPriority.important,
      note: '非常热门，建议提前1个月',
      leadTimeDays: 30,
    ),
  ];

  /// 美国
  static final List<SmartChecklistSuggestion> _usaSuggestions = [
    SmartChecklistSuggestion(
      title: '护照（有效期6个月以上）',
      category: ChecklistCategory.documents,
      priority: ChecklistPriority.critical,
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '美国签证（B1/B2）',
      category: ChecklistCategory.documents,
      priority: ChecklistPriority.critical,
      note: '需面签，建议提前2-3个月准备',
      leadTimeDays: 60,
    ),
    SmartChecklistSuggestion(
      title: 'EVUS登记',
      category: ChecklistCategory.documents,
      priority: ChecklistPriority.critical,
      note: '持10年签证需提前登记',
      leadTimeDays: 3,
    ),
    SmartChecklistSuggestion(
      title: '美元现金',
      category: ChecklistCategory.money,
      priority: ChecklistPriority.important,
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '美国电话卡 / eSIM',
      category: ChecklistCategory.electronics,
      priority: ChecklistPriority.important,
      leadTimeDays: 3,
    ),
    SmartChecklistSuggestion(
      title: '旅行保险（含医疗）',
      category: ChecklistCategory.documents,
      priority: ChecklistPriority.important,
      note: '美国医疗费用高昂',
      leadTimeDays: 3,
    ),
  ];

  /// 英国
  static final List<SmartChecklistSuggestion> _ukSuggestions = [
    SmartChecklistSuggestion(
      title: '护照（有效期6个月以上）',
      category: ChecklistCategory.documents,
      priority: ChecklistPriority.critical,
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '英国签证',
      category: ChecklistCategory.documents,
      priority: ChecklistPriority.critical,
      leadTimeDays: 21,
    ),
    SmartChecklistSuggestion(
      title: '英镑现金',
      category: ChecklistCategory.money,
      priority: ChecklistPriority.important,
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '英国转换插头（G型）',
      category: ChecklistCategory.electronics,
      priority: ChecklistPriority.important,
      note: '英国为三扁方脚插头',
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '雨伞 / 防水外套',
      category: ChecklistCategory.clothing,
      priority: ChecklistPriority.important,
      note: '英国天气多变，随时可能下雨',
      leadTimeDays: null,
    ),
  ];

  /// 韩国
  static final List<SmartChecklistSuggestion> _koreaSuggestions = [
    SmartChecklistSuggestion(
      title: '护照（有效期6个月以上）',
      category: ChecklistCategory.documents,
      priority: ChecklistPriority.critical,
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '韩国签证',
      category: ChecklistCategory.documents,
      priority: ChecklistPriority.critical,
      leadTimeDays: 7,
    ),
    SmartChecklistSuggestion(
      title: '韩元现金',
      category: ChecklistCategory.money,
      priority: ChecklistPriority.important,
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '韩国eSIM / 电话卡',
      category: ChecklistCategory.electronics,
      priority: ChecklistPriority.important,
      leadTimeDays: 3,
    ),
    SmartChecklistSuggestion(
      title: 'T-money交通卡',
      category: ChecklistCategory.documents,
      priority: ChecklistPriority.important,
      note: '地铁公交必备',
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '韩国转换插头（C型）',
      category: ChecklistCategory.electronics,
      priority: ChecklistPriority.important,
      leadTimeDays: null,
    ),
  ];

  /// 新加坡
  static final List<SmartChecklistSuggestion> _singaporeSuggestions = [
    SmartChecklistSuggestion(
      title: '护照（有效期6个月以上）',
      category: ChecklistCategory.documents,
      priority: ChecklistPriority.critical,
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '新加坡入境卡（SG Arrival Card）',
      category: ChecklistCategory.documents,
      priority: ChecklistPriority.critical,
      note: '入境前3天内在线填写',
      leadTimeDays: 3,
    ),
    SmartChecklistSuggestion(
      title: '新加坡元现金',
      category: ChecklistCategory.money,
      priority: ChecklistPriority.important,
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '新加坡eSIM',
      category: ChecklistCategory.electronics,
      priority: ChecklistPriority.important,
      leadTimeDays: 3,
    ),
    SmartChecklistSuggestion(
      title: '轻便夏装',
      category: ChecklistCategory.clothing,
      priority: ChecklistPriority.optional,
      note: '全年炎热潮湿',
      leadTimeDays: null,
    ),
  ];

  /// 马来西亚
  static final List<SmartChecklistSuggestion> _malaysiaSuggestions = [
    SmartChecklistSuggestion(
      title: '护照（有效期6个月以上）',
      category: ChecklistCategory.documents,
      priority: ChecklistPriority.critical,
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '马来西亚入境卡（MDAC）',
      category: ChecklistCategory.documents,
      priority: ChecklistPriority.critical,
      note: '入境前3天内在线填写',
      leadTimeDays: 3,
    ),
    SmartChecklistSuggestion(
      title: '马来西亚林吉特现金',
      category: ChecklistCategory.money,
      priority: ChecklistPriority.important,
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '马来西亚eSIM',
      category: ChecklistCategory.electronics,
      priority: ChecklistPriority.important,
      leadTimeDays: 3,
    ),
    SmartChecklistSuggestion(
      title: '英标转换插头（G型）',
      category: ChecklistCategory.electronics,
      priority: ChecklistPriority.important,
      leadTimeDays: null,
    ),
  ];

  /// 印度尼西亚/巴厘岛
  static final List<SmartChecklistSuggestion> _indonesiaSuggestions = [
    SmartChecklistSuggestion(
      title: '护照（有效期6个月以上）',
      category: ChecklistCategory.documents,
      priority: ChecklistPriority.critical,
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '印尼落地签 / 电子签',
      category: ChecklistCategory.documents,
      priority: ChecklistPriority.critical,
      note: '可落地签或提前申请电子签',
      leadTimeDays: 7,
    ),
    SmartChecklistSuggestion(
      title: '印尼盾现金',
      category: ChecklistCategory.money,
      priority: ChecklistPriority.important,
      note: '建议换100-200万印尼盾',
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '印尼eSIM / 电话卡',
      category: ChecklistCategory.electronics,
      priority: ChecklistPriority.important,
      leadTimeDays: 3,
    ),
    SmartChecklistSuggestion(
      title: '高倍数防晒霜',
      category: ChecklistCategory.clothing,
      priority: ChecklistPriority.important,
      note: '赤道阳光强烈',
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '防蚊液',
      category: ChecklistCategory.medicine,
      priority: ChecklistPriority.important,
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '泳衣 & 浮潜装备',
      category: ChecklistCategory.clothing,
      priority: ChecklistPriority.optional,
      note: '海滩活动必备',
      leadTimeDays: null,
    ),
  ];

  /// 通用推荐（当目的地不在列表中时）
  static final List<SmartChecklistSuggestion> _genericSuggestions = [
    SmartChecklistSuggestion(
      title: '护照（有效期6个月以上）',
      category: ChecklistCategory.documents,
      priority: ChecklistPriority.critical,
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '签证',
      category: ChecklistCategory.documents,
      priority: ChecklistPriority.critical,
      note: '请确认目的地签证要求',
      leadTimeDays: 21,
    ),
    SmartChecklistSuggestion(
      title: '机票确认单',
      category: ChecklistCategory.documents,
      priority: ChecklistPriority.critical,
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '酒店预订确认',
      category: ChecklistCategory.documents,
      priority: ChecklistPriority.critical,
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '当地货币现金',
      category: ChecklistCategory.money,
      priority: ChecklistPriority.important,
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '国际电话卡 / eSIM',
      category: ChecklistCategory.electronics,
      priority: ChecklistPriority.important,
      leadTimeDays: 3,
    ),
    SmartChecklistSuggestion(
      title: '转换插头',
      category: ChecklistCategory.electronics,
      priority: ChecklistPriority.important,
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '旅行保险',
      category: ChecklistCategory.documents,
      priority: ChecklistPriority.important,
      leadTimeDays: 3,
    ),
    SmartChecklistSuggestion(
      title: '充电宝 + 数据线',
      category: ChecklistCategory.electronics,
      priority: ChecklistPriority.important,
      leadTimeDays: null,
    ),
    SmartChecklistSuggestion(
      title: '常用药品',
      category: ChecklistCategory.medicine,
      priority: ChecklistPriority.optional,
      leadTimeDays: null,
    ),
  ];

  /// 根据目的地获取推荐
  static List<SmartChecklistSuggestion> getSuggestions(String destination) {
    final key = _destinationMap.keys.firstWhere(
      (k) => destination.toLowerCase().contains(k.toLowerCase()) ||
             k.toLowerCase().contains(destination.toLowerCase()),
      orElse: () => '',
    );
    return key.isEmpty ? _genericSuggestions : _destinationMap[key]!;
  }
}

/// 智能推荐项
class SmartChecklistSuggestion {
  final String title;
  final ChecklistCategory category;
  final ChecklistPriority priority;
  final String? note;
  final int? leadTimeDays; // 提前多少天准备

  const SmartChecklistSuggestion({
    required this.title,
    required this.category,
    required this.priority,
    this.note,
    this.leadTimeDays,
  });

  /// 转换为 ChecklistItem
  ChecklistItem toChecklistItem({String? id}) {
    return ChecklistItem(
      id: id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      category: category,
      priority: priority,
      note: note,
    );
  }
}
