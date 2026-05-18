import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:travel_companion/core/theme/theme.dart';

/// 全局背景 — 极淡绿底 + 模糊圆晕光斑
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
    if (colors != null) {
      return Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: colors!,
          ),
        ),
        child: child,
      );
    }

    return Container(
      color: AppColors.background,
      child: Stack(
        children: [
          // 绿色圆晕 — 左上
          Positioned(
            top: -60,
            left: -40,
            child: _BlurOrb(
              size: 260,
              color: const Color(0xFF3DAD6F).withOpacity(0.08),
            ),
          ),
          // 浅蓝圆晕 — 右上
          Positioned(
            top: 120,
            right: -50,
            child: _BlurOrb(
              size: 200,
              color: const Color(0xFF6EC5E9).withOpacity(0.06),
            ),
          ),
          // 浅粉圆晕 — 左下
          Positioned(
            bottom: 100,
            left: -30,
            child: _BlurOrb(
              size: 220,
              color: const Color(0xFFF2B5A8).withOpacity(0.05),
            ),
          ),
          // 内容
          child,
        ],
      ),
    );
  }
}

/// 高斯模糊圆形光斑
class _BlurOrb extends StatelessWidget {
  final double size;
  final Color color;

  const _BlurOrb({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return ImageFiltered(
      imageFilter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
        ),
      ),
    );
  }
}
