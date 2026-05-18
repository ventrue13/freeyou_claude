import 'package:flutter/material.dart';
import 'package:travel_companion/core/theme/theme.dart';

/// 全局渐变背景容器 — 从上到下淡紫白→微蓝白→白
/// 用于替代纯色 Scaffold 背景，增加视觉层次
class GradientBackground extends StatelessWidget {
  final Widget child;
  final List<Color>? colors;

  const GradientBackground({
    super.key,
    required this.child,
    this.colors,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: colors ?? AppColors.gradientBackground,
          stops: colors != null ? null : const [0.0, 0.4, 1.0],
        ),
      ),
      child: child,
    );
  }
}
