import 'package:flutter/material.dart';
import 'package:travel_companion/core/theme/theme.dart';
import 'package:travel_companion/core/widgets/gradient_background.dart';
import 'package:travel_companion/core/model/weather_day.dart';
import 'package:travel_companion/core/widgets/tc_card.dart';
import 'package:travel_companion/core/widgets/tc_net_image.dart';
import 'package:travel_companion/core/widgets/tc_top_bar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:travel_companion/data/repository/plan_repository.dart';

class _OutfitStyle {
  final String name;
  final IconData icon;
  _OutfitStyle(this.name, this.icon);
}

class _OutfitRecommendation {
  final String title;
  final String description;
  final String imageUrl;
  final String weather;
  final String tempRange;
  final List<String> items;

  const _OutfitRecommendation({
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.weather,
    required this.tempRange,
    required this.items,
  });
}

final _mockOutfits = [
  _OutfitRecommendation(
    title: '清新日系通勤风',
    description: '适合白天逛街和神社参观，轻便舒适',
    imageUrl: 'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=400&q=80',
    weather: '晴天',
    tempRange: '18-24°C',
    items: ['白色衬衫', '浅色阔腿裤', '帆布鞋', '草编包'],
  ),
  _OutfitRecommendation(
    title: '街头潮流风',
    description: '适合涩谷原宿逛街，拍照出片率高',
    imageUrl: 'https://images.unsplash.com/photo-1509631179647-0177331693ae?auto=format&fit=crop&w=400&q=80',
    weather: '多云',
    tempRange: '16-22°C',
    items: ['oversize卫衣', '工装裤', '板鞋', '棒球帽'],
  ),
  _OutfitRecommendation(
    title: '优雅轻熟风',
    description: '适合高级餐厅和表参道购物',
    imageUrl: 'https://images.unsplash.com/photo-1487222477894-8943e31ef7b2?auto=format&fit=crop&w=400&q=80',
    weather: '晴天',
    tempRange: '20-26°C',
    items: ['针织开衫', '半身裙', '小白鞋', '单肩包'],
  ),
  _OutfitRecommendation(
    title: '舒适防雨装',
    description: '应对突发阵雨，保持干爽又时尚',
    imageUrl: 'https://images.unsplash.com/photo-1434389677669-e08b4cda3a2e?auto=format&fit=crop&w=400&q=80',
    weather: '小雨',
    tempRange: '14-18°C',
    items: ['防水风衣', '直筒牛仔裤', '防水靴', '折叠伞'],
  ),
];

class PlanWeatherOutfitScreen extends ConsumerStatefulWidget {
  const PlanWeatherOutfitScreen({super.key});

  @override
  ConsumerState<PlanWeatherOutfitScreen> createState() => _PlanWeatherOutfitScreenState();
}

class _PlanWeatherOutfitScreenState extends ConsumerState<PlanWeatherOutfitScreen> {
  double _height = 165;
  double _weight = 55;
  int _selectedStyleIndex = 0;

  final _styles = [
    _OutfitStyle('日系清新', Icons.local_florist_outlined),
    _OutfitStyle('街头潮流', Icons.skateboarding_outlined),
    _OutfitStyle('优雅轻熟', Icons.diamond_outlined),
    _OutfitStyle('运动休闲', Icons.directions_run_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GradientBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              const TcTopBar(titleText: '天气穿搭'),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
                  children: [
                    // Weather summary
                    _WeatherSummaryCard(),
                    const SizedBox(height: 20),
                    // Daily forecast strip
                    _DailyForecastStrip(days: ref.watch(weatherForecastProvider)),
                    const SizedBox(height: 20),
                    // Body settings
                    _BodySettingsCard(
                      height: _height,
                      weight: _weight,
                      onHeightChanged: (v) => setState(() => _height = v),
                      onWeightChanged: (v) => setState(() => _weight = v),
                    ),
                    const SizedBox(height: 20),
                    // Style picker
                    _StylePicker(
                      styles: _styles,
                      selectedIndex: _selectedStyleIndex,
                      onSelected: (i) => setState(() => _selectedStyleIndex = i),
                    ),
                    const SizedBox(height: 24),
                    // Outfit recommendations
                    Text(
                      '推荐穿搭方案',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
                    ),
                    const SizedBox(height: 12),
                    ..._mockOutfits.map((o) => Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: _OutfitCard(outfit: o),
                    )),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WeatherSummaryCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return TcCard(
      gradient: const LinearGradient(
        colors: [Color(0xFF3DAD6F), Color(0xFF2E9E88)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('东京 · 旅行期间天气', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Text('18-26°C', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: Colors.white)),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('以晴为主', style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.85))),
                        Text('偶有阵雨', style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.7))),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text('建议携带轻薄外套和折叠伞', style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.8))),
              ],
            ),
          ),
          const Icon(Icons.wb_sunny, size: 48, color: Colors.white38),
        ],
      ),
    );
  }
}

class _BodySettingsCard extends StatelessWidget {
  final double height;
  final double weight;
  final ValueChanged<double> onHeightChanged;
  final ValueChanged<double> onWeightChanged;

  const _BodySettingsCard({
    required this.height,
    required this.weight,
    required this.onHeightChanged,
    required this.onWeightChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TcCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.person_outline, size: 18, color: AppColors.primary),
              const SizedBox(width: 6),
              const Text('身材设置', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
              const Spacer(),
              Text(
                '${height.toInt()}cm / ${weight.toInt()}kg',
                style: const TextStyle(fontSize: 12, color: AppColors.primary, fontWeight: FontWeight.w600),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Height slider
          Row(
            children: [
              SizedBox(
                width: 40,
                child: Text('身高', style: TextStyle(fontSize: 12, color: AppColors.textMuted)),
              ),
              Expanded(
                child: SliderTheme(
                  data: SliderThemeData(
                    activeTrackColor: AppColors.primary,
                    inactiveTrackColor: AppColors.primaryBg,
                    thumbColor: AppColors.primary,
                    overlayColor: AppColors.primary.withOpacity(0.1),
                    trackHeight: 4,
                    thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7),
                  ),
                  child: Slider(
                    value: height,
                    min: 140,
                    max: 200,
                    onChanged: onHeightChanged,
                  ),
                ),
              ),
              SizedBox(
                width: 48,
                child: Text('${height.toInt()} cm', style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
              ),
            ],
          ),
          // Weight slider
          Row(
            children: [
              SizedBox(
                width: 40,
                child: Text('体重', style: TextStyle(fontSize: 12, color: AppColors.textMuted)),
              ),
              Expanded(
                child: SliderTheme(
                  data: SliderThemeData(
                    activeTrackColor: AppColors.primary,
                    inactiveTrackColor: AppColors.primaryBg,
                    thumbColor: AppColors.primary,
                    overlayColor: AppColors.primary.withOpacity(0.1),
                    trackHeight: 4,
                    thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7),
                  ),
                  child: Slider(
                    value: weight,
                    min: 35,
                    max: 120,
                    onChanged: onWeightChanged,
                  ),
                ),
              ),
              SizedBox(
                width: 48,
                child: Text('${weight.toInt()} kg', style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StylePicker extends StatelessWidget {
  final List<_OutfitStyle> styles;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  const _StylePicker({
    required this.styles,
    required this.selectedIndex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('风格偏好', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
        const SizedBox(height: 12),
        Row(
          children: List.generate(styles.length, (i) {
            final selected = i == selectedIndex;
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(right: i < styles.length - 1 ? 10 : 0),
                child: GestureDetector(
                  onTap: () => onSelected(i),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      color: selected ? null : AppColors.surface,
                      gradient: selected ? const LinearGradient(colors: AppColors.gradientPrimary) : null,
                      borderRadius: BorderRadius.circular(AppRadius.lg),
                      border: selected ? null : Border.all(color: AppColors.border, width: 0.5),
                    ),
                    child: Column(
                      children: [
                        Icon(styles[i].icon, size: 22, color: selected ? Colors.white : AppColors.textMuted),
                        const SizedBox(height: 6),
                        Text(
                          styles[i].name,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: selected ? Colors.white : AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}

class _OutfitCard extends StatelessWidget {
  final _OutfitRecommendation outfit;
  const _OutfitCard({required this.outfit});

  @override
  Widget build(BuildContext context) {
    return TcCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Preview image area
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: SizedBox(
              height: 200,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  TcNetImage(url: outfit.imageUrl, fit: BoxFit.cover),
                  // Gradient overlay
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 80,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Colors.transparent, Colors.black.withOpacity(0.5)],
                        ),
                      ),
                    ),
                  ),
                  // Weather badge
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.thermostat_outlined, size: 14, color: AppColors.primary),
                          const SizedBox(width: 3),
                          Text(outfit.tempRange, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.primary)),
                        ],
                      ),
                    ),
                  ),
                  // AI preview badge
                  Positioned(
                    top: 12,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: [Color(0xFF3DAD6F), Color(0xFF2E9E88)]),
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.auto_awesome, size: 12, color: Colors.white),
                          SizedBox(width: 4),
                          Text('AI 预览', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Colors.white)),
                        ],
                      ),
                    ),
                  ),
                  // Title on image
                  Positioned(
                    bottom: 12,
                    left: 16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(outfit.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white)),
                        const SizedBox(height: 2),
                        Text(outfit.description, style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.85))),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Items list
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('搭配单品', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: outfit.items.map((item) => Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.primaryBg,
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                    ),
                    child: Text(
                      item,
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.primary),
                    ),
                  )).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 每日天气预报横向滚动条
class _DailyForecastStrip extends StatelessWidget {
  final List<WeatherDay> days;
  const _DailyForecastStrip({required this.days});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('逐日天气', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
        const SizedBox(height: 12),
        SizedBox(
          height: 120,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: days.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (context, i) {
              final day = days[i];
              return Container(
                width: 80,
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                  boxShadow: AppShadows.card,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      i == 0 ? '今天' : 'Day ${i + 1}',
                      style: const TextStyle(fontSize: 11, color: AppColors.textMuted, fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 6),
                    Icon(day.icon, size: 24, color: day.iconColor),
                    const SizedBox(height: 6),
                    Text(
                      '${day.tempHigh}°/${day.tempLow}°',
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      day.condition,
                      style: const TextStyle(fontSize: 10, color: AppColors.textMuted),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
