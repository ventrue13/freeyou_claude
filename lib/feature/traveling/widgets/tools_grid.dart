import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../app.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/tc_card.dart';

/// 4宫格工具按钮
class ToolsGrid extends StatelessWidget {
  const ToolsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final tools = <_Tool>[
      _Tool(
        icon: Icons.headphones_outlined,
        label: '景点讲解',
        gradient: AppColors.gradientPrimary,
        onTap: () => context.push(AppRoutes.scenicPlayer),
      ),
      _Tool(
        icon: Icons.navigation_outlined,
        label: '路线导航',
        gradient: AppColors.gradientOcean,
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('路线导航功能开发中，敬请期待'),
              backgroundColor: AppColors.primary,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.lg),
              ),
            ),
          );
        },
      ),
      _Tool(
        icon: Icons.fingerprint,
        label: '景点打卡',
        gradient: AppColors.gradientSunset,
        onTap: () => context.push(AppRoutes.checkin, extra: {
          'spotName': '浅草寺',
          'city': '东京',
          'country': '日本',
          'imageUrl': 'https://images.unsplash.com/photo-1583248369069-9d91f1640fe6?auto=format&fit=crop&w=600&q=80',
        }),
      ),
      _Tool(
        icon: Icons.grid_view_rounded,
        label: '实用工具',
        gradient: AppColors.gradientWarm,
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('实用工具开发中，包含翻译、汇率、记账等功能'),
              backgroundColor: AppColors.primary,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.lg),
              ),
            ),
          );
        },
      ),
    ];

    return TcCard(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
      child: Row(
        children: [
          for (final t in tools)
            Expanded(
              child: GestureDetector(
                onTap: t.onTap,
                behavior: HitTestBehavior.opaque,
                child: Column(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: t.gradient.map((c) => c.withOpacity(0.12)).toList(),
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(t.icon, size: 22, color: t.gradient.first),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      t.label,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _Tool {
  final IconData icon;
  final String label;
  final List<Color> gradient;
  final VoidCallback? onTap;
  _Tool({required this.icon, required this.label, this.gradient = const [AppColors.primary, AppColors.primaryDark], this.onTap});
}
