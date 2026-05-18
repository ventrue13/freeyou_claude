import 'package:flutter/material.dart';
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
              const TcTopBar(titleText: '我的', showBack: false),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
                  children: [
                    _UserCard(),
                    const SizedBox(height: 16),
                    _MenuList(items: const [
                      _MenuItem(icon: Icons.flight_takeoff, label: '我的行程', count: '3'),
                      _MenuItem(icon: Icons.favorite_outline, label: '我的收藏'),
                      _MenuItem(icon: Icons.workspace_premium_outlined, label: '会员中心'),
                    ]),
                    const SizedBox(height: 16),
                    _MenuList(items: const [
                      _MenuItem(icon: Icons.headphones_outlined, label: '讲解设置'),
                      _MenuItem(icon: Icons.download_outlined, label: '离线下载'),
                      _MenuItem(icon: Icons.notifications_outlined, label: '消息中心'),
                    ]),
                    const SizedBox(height: 16),
                    _MenuList(items: const [
                      _MenuItem(icon: Icons.settings_outlined, label: '设置'),
                      _MenuItem(icon: Icons.help_outline, label: '帮助与反馈'),
                      _MenuItem(icon: Icons.info_outline, label: '关于我们'),
                    ]),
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
  @override
  Widget build(BuildContext context) {
    return TcCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: AppColors.gradientPrimary),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Icon(Icons.person, size: 28, color: Colors.white),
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
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.primaryBg,
                        AppColors.primaryBg.withOpacity(0.5),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                    border: Border.all(color: AppColors.primaryBorder.withOpacity(0.5)),
                  ),
                  child: const Text(
                    '✨ 普通会员 · 成长值 1280',
                    style: TextStyle(
                      fontSize: 11,
                      color: AppColors.primaryDark,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: AppColors.textMuted),
        ],
      ),
    );
  }
}

class _MenuItem {
  final IconData icon;
  final String label;
  final String? count;
  const _MenuItem({required this.icon, required this.label, this.count});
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
              onTap: () {},
            ),
            if (i < items.length - 1)
              const Divider(color: AppColors.border, height: 1, indent: 56),
          ],
        ],
      ),
    );
  }
}
