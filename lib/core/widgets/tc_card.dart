import 'package:flutter/material.dart';
import '../theme/theme.dart';

/// Apple-style 高级卡片 — 微妙边框 + 柔和阴影 + 圆角
class TcCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double radius;
  final Color? color;
  final bool shadow;
  final VoidCallback? onTap;
  final BoxBorder? border;
  final Gradient? gradient;

  const TcCard({
    super.key,
    required this.child,
    this.padding,
    this.radius = AppRadius.xl,
    this.color,
    this.shadow = true,
    this.onTap,
    this.border,
    this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    final card = Container(
      padding: padding ?? const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: gradient == null ? (color ?? AppColors.surface) : null,
        gradient: gradient,
        borderRadius: BorderRadius.circular(radius),
        boxShadow: shadow ? AppShadows.card : null,
        border: border ?? Border.all(
          color: AppColors.border,
          width: 0.5,
        ),
      ),
      child: child,
    );

    if (onTap != null) {
      return GestureDetector(
        onTap: onTap,
        child: card,
      );
    }
    return card;
  }
}
