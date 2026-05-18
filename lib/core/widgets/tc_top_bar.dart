import 'package:flutter/material.dart';
import '../theme/theme.dart';

/// 通用顶部导航栏
class TcTopBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget? title;
  final String? titleText;
  final Widget? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onBack;
  final bool showBack;
  final Color? backgroundColor;
  final Color? titleColor;

  const TcTopBar({
    super.key,
    this.title,
    this.titleText,
    this.subtitle,
    this.leading,
    this.trailing,
    this.onBack,
    this.showBack = true,
    this.backgroundColor,
    this.titleColor,
  });

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    final titleWidget = title ??
        (titleText != null
            ? Text(
                titleText!,
                style: AppTypography.h3.copyWith(color: titleColor),
              )
            : const SizedBox.shrink());

    return Container(
      color: backgroundColor ?? Colors.transparent,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      height: 56,
      child: Row(
        children: [
          SizedBox(
            width: 40,
            child: leading ??
                (showBack
                    ? IconButton(
                        icon: const Icon(Icons.arrow_back_ios_new, size: 18),
                        color: titleColor ?? AppColors.textPrimary,
                        onPressed: onBack ?? () => Navigator.of(context).maybePop(),
                      )
                    : null),
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                DefaultTextStyle.merge(
                  style: AppTypography.h3.copyWith(color: titleColor),
                  child: titleWidget,
                ),
                if (subtitle != null)
                  DefaultTextStyle.merge(
                    style: AppTypography.tiny.copyWith(
                      color: titleColor?.withOpacity(0.7) ?? AppColors.textMuted,
                    ),
                    child: subtitle!,
                  ),
              ],
            ),
          ),
          SizedBox(
            width: 40,
            child: trailing != null
                ? Center(child: trailing!)
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}
