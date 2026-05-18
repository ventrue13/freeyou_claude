import 'package:flutter/material.dart';
import '../theme/theme.dart';

/// AI 旅伴浮动按钮 — 渐变胶囊 + 闪光图标
class AiCompanionFab extends StatelessWidget {
  final VoidCallback onTap;
  final String label;

  const AiCompanionFab({
    super.key,
    required this.onTap,
    this.label = 'AI 旅伴',
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.fromLTRB(10, 10, 16, 10),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: AppColors.gradientPrimary),
          borderRadius: BorderRadius.circular(AppRadius.pill),
          boxShadow: AppShadows.fab,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.25),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: const Icon(
                Icons.auto_awesome,
                size: 14,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.3,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
