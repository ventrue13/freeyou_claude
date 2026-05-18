import 'package:flutter/material.dart';
import '../theme/theme.dart';

/// Apple-style 卡片 — 无边框、极轻阴影、充足内边距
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
        // No border by default — Apple style
        border: border,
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
