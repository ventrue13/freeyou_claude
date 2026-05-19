/// 探索新地点 - 景点推荐数据
class MockExploreData {
  /// 地区标签
  static const List<String> regions = [
    '亚洲',
    '欧洲',
    '南美洲',
    '北美洲',
    '大洋洲',
    '非洲',
  ];

  /// 景点推荐数据
  static final List<ExploreDestination> destinations = [
    ExploreDestination(
      id: 'bali-001',
      country: '印度尼西亚',
      city: '巴厘岛',
      region: '亚洲',
      rating: 5.0,
      reviewCount: 213,
      imageUrl: 'https://images.unsplash.com/photo-1537996194471-e657df975ab4?auto=format&fit=crop&w=600&q=80',
      isFavorite: false,
    ),
    ExploreDestination(
      id: 'kyoto-001',
      country: '日本',
      city: '京都',
      region: '亚洲',
      rating: 4.9,
      reviewCount: 342,
      imageUrl: 'https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e?auto=format&fit=crop&w=600&q=80',
      isFavorite: true,
    ),
    ExploreDestination(
      id: 'paris-001',
      country: '法国',
      city: '巴黎',
      region: '欧洲',
      rating: 4.8,
      reviewCount: 567,
      imageUrl: 'https://images.unsplash.com/photo-1502602898657-3e91760cbb34?auto=format&fit=crop&w=600&q=80',
      isFavorite: false,
    ),
    ExploreDestination(
      id: 'santorini-001',
      country: '希腊',
      city: '圣托里尼',
      region: '欧洲',
      rating: 4.9,
      reviewCount: 189,
      imageUrl: 'https://images.unsplash.com/photo-1570077188670-e3a8d69ac5ff?auto=format&fit=crop&w=600&q=80',
      isFavorite: false,
    ),
    ExploreDestination(
      id: 'machu-001',
      country: '秘鲁',
      city: '马丘比丘',
      region: '南美洲',
      rating: 4.7,
      reviewCount: 156,
      imageUrl: 'https://images.unsplash.com/photo-1587595431973-160d0d94add1?auto=format&fit=crop&w=600&q=80',
      isFavorite: false,
    ),
    ExploreDestination(
      id: 'banff-001',
      country: '加拿大',
      city: '班夫',
      region: '北美洲',
      rating: 4.8,
      reviewCount: 234,
      imageUrl: 'https://images.unsplash.com/photo-1533240332313-0db49b459ad6?auto=format&fit=crop&w=600&q=80',
      isFavorite: false,
    ),
    ExploreDestination(
      id: 'sydney-001',
      country: '澳大利亚',
      city: '悉尼',
      region: '大洋洲',
      rating: 4.6,
      reviewCount: 312,
      imageUrl: 'https://images.unsplash.com/photo-1506973035872-a4ec16b8e8d9?auto=format&fit=crop&w=600&q=80',
      isFavorite: false,
    ),
    ExploreDestination(
      id: 'cairo-001',
      country: '埃及',
      city: '开罗',
      region: '非洲',
      rating: 4.5,
      reviewCount: 178,
      imageUrl: 'https://images.unsplash.com/photo-1572252009286-268acec5ca0a?auto=format&fit=crop&w=600&q=80',
      isFavorite: false,
    ),
  ];

  /// 按地区筛选
  static List<ExploreDestination> getByRegion(String region) {
    return destinations.where((d) => d.region == region).toList();
  }
}

/// 探索目的地模型
class ExploreDestination {
  final String id;
  final String country;
  final String city;
  final String region;
  final double rating;
  final int reviewCount;
  final String imageUrl;
  final bool isFavorite;

  const ExploreDestination({
    required this.id,
    required this.country,
    required this.city,
    required this.region,
    required this.rating,
    required this.reviewCount,
    required this.imageUrl,
    required this.isFavorite,
  });
}
