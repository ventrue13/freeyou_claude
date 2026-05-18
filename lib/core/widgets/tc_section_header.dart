import 'package:flutter/material.dart';
import '../theme/theme.dart';

/// 节标题：左侧标题 + 右侧"查看全部 >"
class TcSectionHeader extends StatelessWidget {
  final String title;
  final String? action;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final Color? titleColor;
  final Color? actionColor;

  const TcSectionHeader({
    super.key,
    required this.title,
    this.action = '查看全部',
    this.onTap,
    this.padding = EdgeInsets.zero,
    this.titleColor,
    this.actionColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: AppTypography.h2.copyWith(
                fontSize: 16,
                color: titleColor,
              ),
            ),
          ),
          if (action != null)
            GestureDetector(
              onTap: onTap,
              behavior: HitTestBehavior.opaque,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    action!,
                    style: AppTypography.caption.copyWith(
                      color: actionColor ?? AppColors.textMuted,
                    ),
                  ),
                  const SizedBox(width: 2),
                  Icon(
                    Icons.chevron_right,
                    size: 16,
                    color: actionColor ?? AppColors.textMuted,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
