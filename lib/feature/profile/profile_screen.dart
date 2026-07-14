import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:travel_companion/app.dart';
import 'package:travel_companion/core/theme/theme.dart';
import 'package:travel_companion/core/widgets/gradient_background.dart';
import 'package:travel_companion/core/widgets/tc_card.dart';
import 'package:travel_companion/core/widgets/tc_top_bar.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GradientBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              TcTopBar(
                titleText: '我的',
                showBack: false,
                trailing: GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('设置页面开发中'),
                        backgroundColor: AppColors.primary,
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppRadius.lg),
                        ),
                      ),
                    );
                  },
                  child: const Icon(Icons.settings_outlined, size: 20, color: AppColors.textSecondary),
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
                  children: [
                    _UserCard(
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: const Text('个人资料编辑页开发中'),
                            backgroundColor: AppColors.primary,
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(AppRadius.lg),
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    _MenuList(
                      items: const [
                        _MenuItem(icon: Icons.flight_takeoff, label: '我的行程', count: '3', route: AppRoutes.itinerary),
                        _MenuItem(icon: Icons.favorite_outline, label: '我的收藏', route: AppRoutes.planRecommendation),
                        _MenuItem(icon: Icons.workspace_premium_outlined, label: '会员中心', route: AppRoutes.profile),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _MenuList(
                      items: const [
                        _MenuItem(icon: Icons.headphones_outlined, label: '讲解设置', route: AppRoutes.scenicPlayer),
                        _MenuItem(icon: Icons.download_outlined, label: '离线下载', route: AppRoutes.profile),
                        _MenuItem(icon: Icons.notifications_outlined, label: '消息中心', route: AppRoutes.profile),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _MenuList(
                      items: const [
                        _MenuItem(icon: Icons.settings_outlined, label: '设置', route: AppRoutes.profile),
                        _MenuItem(icon: Icons.help_outline, label: '帮助与反馈', route: AppRoutes.profile),
                        _MenuItem(icon: Icons.info_outline, label: '关于我们', route: AppRoutes.profile),
                      ],
                    ),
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

class _UserCard extends StatelessWidget {
  final VoidCallback onTap;
  const _UserCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: TcCard(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: const BoxDecoration(
                color: AppColors.primaryBg,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.person, size: 28, color: AppColors.primary),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Emma',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        '普通会员',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textTertiary,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(colors: AppColors.gradientPrimary),
                          borderRadius: BorderRadius.circular(AppRadius.pill),
                        ),
                        child: const Text(
                          '成长值 1280',
                          style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: AppColors.textMuted),
          ],
        ),
      ),
    );
  }
}

class _MenuItem {
  final IconData icon;
  final String label;
  final String? count;
  final String route;
  const _MenuItem({required this.icon, required this.label, this.count, required this.route});
}

class _MenuList extends StatelessWidget {
  final List<_MenuItem> items;
  const _MenuList({required this.items});

  @override
  Widget build(BuildContext context) {
    return TcCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            ListTile(
              leading: Icon(items[i].icon, size: 22, color: AppColors.textSecondary),
              title: Text(
                items[i].label,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (items[i].count != null)
                    Text(
                      items[i].count!,
                      style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
                    ),
                  const SizedBox(width: 6),
                  const Icon(Icons.chevron_right, color: AppColors.textMuted, size: 20),
                ],
              ),
              onTap: () => _handleMenuTap(context, items[i]),
            ),
            if (i < items.length - 1)
              const Divider(color: AppColors.border, height: 1, indent: 56),
          ],
        ],
      ),
    );
  }

  void _handleMenuTap(BuildContext context, _MenuItem item) {
    final label = item.label;
    switch (label) {
      case '我的行程':
        context.push(AppRoutes.itinerary);
        break;
      case '我的收藏':
        context.push(AppRoutes.planRecommendation);
        break;
      case '会员中心':
        context.push(AppRoutes.passport);
        break;
      case '讲解设置':
        context.push(AppRoutes.scenicPlayer);
        break;
      case '消息中心':
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('暂无新消息'),
            backgroundColor: AppColors.primary,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.lg),
            ),
          ),
        );
        break;
      case '离线下载':
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('离线下载功能开发中'),
            backgroundColor: AppColors.primary,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.lg),
            ),
          ),
        );
        break;
      case '设置':
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('设置页面开发中'),
            backgroundColor: AppColors.primary,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.lg),
            ),
          ),
        );
        break;
      case '帮助与反馈':
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('帮助与反馈页面开发中'),
            backgroundColor: AppColors.primary,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.lg),
            ),
          ),
        );
        break;
      case '关于我们':
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('旅伴 v1.0.0 · 让旅行更自由'),
            backgroundColor: AppColors.primary,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.lg),
            ),
          ),
        );
        break;
      default:
        break;
    }
  }
}
