import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:travel_companion/core/model/travel_broadcast.dart';
import 'package:travel_companion/core/theme/theme.dart';
import 'package:travel_companion/data/mock/mock_broadcast_data.dart';

/// 实时播报面板
/// 展示旅行中的实时提醒和播报
class BroadcastPanel extends ConsumerStatefulWidget {
  const BroadcastPanel({super.key});

  @override
  ConsumerState<BroadcastPanel> createState() => _BroadcastPanelState();
}

class _BroadcastPanelState extends ConsumerState<BroadcastPanel> {
  final List<TravelBroadcast> _broadcasts = MockBroadcastData.broadcasts;

  void _markAsRead(String id) {
    setState(() {
      final index = _broadcasts.indexWhere((b) => b.id == id);
      if (index != -1) {
        _broadcasts[index] = _broadcasts[index].copyWith(isRead: true);
      }
    });
  }

  void _markAllAsRead() {
    setState(() {
      for (var i = 0; i < _broadcasts.length; i++) {
        _broadcasts[i] = _broadcasts[i].copyWith(isRead: true);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final unreadCount = _broadcasts.where((b) => !b.isRead).length;
    final unreadBroadcasts = _broadcasts.where((b) => !b.isRead).toList();
    final readBroadcasts = _broadcasts.where((b) => b.isRead).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 头部
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [AppColors.accent, AppColors.accent.withOpacity(0.7)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  child: const Icon(
                    Icons.notifications_active_rounded,
                    color: AppColors.white,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  '实时播报',
                  style: AppTypography.h3,
                ),
                if (unreadCount > 0) ...[
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.accent,
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                    ),
                    child: Text(
                      '$unreadCount',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ],
              ],
            ),
            if (unreadCount > 0)
              GestureDetector(
                onTap: _markAllAsRead,
                child: Text(
                  '全部已读',
                  style: AppTypography.caption.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 14),
        // 未读播报
        if (unreadBroadcasts.isNotEmpty) ...[
          ...unreadBroadcasts.map((broadcast) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _BroadcastCard(
              broadcast: broadcast,
              onTap: () => _markAsRead(broadcast.id),
            ),
          )),
        ] else ...[
          // 空状态
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppRadius.lg),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.check_circle_outline,
                  size: 20,
                  color: AppColors.textMuted,
                ),
                const SizedBox(width: 8),
                Text(
                  '暂无新播报，旅途顺利',
                  style: AppTypography.bodySmall.copyWith(
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
        ],
        // 已读播报（折叠）
        if (readBroadcasts.isNotEmpty) ...[
          const SizedBox(height: 8),
          _ReadBroadcastsList(broadcasts: readBroadcasts),
        ],
      ],
    );
  }
}

class _BroadcastCard extends StatelessWidget {
  final TravelBroadcast broadcast;
  final VoidCallback onTap;

  const _BroadcastCard({
    required this.broadcast,
    required this.onTap,
  });

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final diff = now.difference(time);
    if (diff.inMinutes < 1) return '刚刚';
    if (diff.inMinutes < 60) return '${diff.inMinutes}分钟前';
    if (diff.inHours < 24) return '${diff.inHours}小时前';
    return '${diff.inDays}天前';
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              broadcast.priority.color.withOpacity(0.08),
              AppColors.surface,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(
            color: broadcast.priority.color.withOpacity(0.15),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                // 类型图标
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: broadcast.priority.color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                  ),
                  child: Center(
                    child: Text(
                      broadcast.type.icon,
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                // 类型标签
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: broadcast.priority.color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                  ),
                  child: Text(
                    broadcast.type.label,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: broadcast.priority.color,
                    ),
                  ),
                ),
                const Spacer(),
                // 时间
                Text(
                  _formatTime(broadcast.triggerTime),
                  style: AppTypography.caption.copyWith(
                    color: AppColors.textMuted,
                  ),
                ),
                // 未读指示
                if (!broadcast.isRead) ...[
                  const SizedBox(width: 6),
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: broadcast.priority.color,
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 10),
            // 标题
            Text(
              broadcast.title,
              style: AppTypography.body.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 4),
            // 内容
            Text(
              broadcast.message,
              style: AppTypography.bodySmall.copyWith(
                color: AppColors.textSecondary,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReadBroadcastsList extends StatefulWidget {
  final List<TravelBroadcast> broadcasts;

  const _ReadBroadcastsList({required this.broadcasts});

  @override
  State<_ReadBroadcastsList> createState() => _ReadBroadcastsListState();
}

class _ReadBroadcastsListState extends State<_ReadBroadcastsList> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: () => setState(() => _expanded = !_expanded),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                _expanded ? '收起历史播报' : '查看历史播报 (${widget.broadcasts.length})',
                style: AppTypography.caption.copyWith(
                  color: AppColors.textMuted,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 4),
              AnimatedRotation(
                turns: _expanded ? 0.5 : 0,
                duration: const Duration(milliseconds: 200),
                child: Icon(
                  Icons.keyboard_arrow_down,
                  size: 16,
                  color: AppColors.textMuted,
                ),
              ),
            ],
          ),
        ),
        if (_expanded) ...[
          const SizedBox(height: 10),
          ...widget.broadcasts.map((broadcast) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Opacity(
              opacity: 0.6,
              child: _BroadcastCard(
                broadcast: broadcast,
                onTap: () {},
              ),
            ),
          )),
        ],
      ],
    );
  }
}
