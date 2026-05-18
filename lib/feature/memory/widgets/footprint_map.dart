import 'package:flutter/material.dart';
import '../../../core/theme/theme.dart';

/// 旅行回忆页底部足迹地图（mock 路径绘制）
class FootprintMap extends StatelessWidget {
  const FootprintMap({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.xl),
      child: SizedBox(
        height: 160,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFFE5E7EB),
                    Color(0xFFD1D5DB),
                    Color(0xFFE5E7EB),
                  ],
                ),
              ),
            ),
            // 地图网格装饰
            CustomPaint(
              painter: _GridPainter(),
              size: Size.infinite,
            ),
            // 路径
            CustomPaint(
              painter: _RoutePainter(),
              size: Size.infinite,
            ),
          ],
        ),
      ),
    );
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.5)
      ..strokeWidth = 0.5;
    const step = 30.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _RoutePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    // 控制点
    final p1 = Offset(w * 0.10, h * 0.80);
    final p2 = Offset(w * 0.50, h * 0.40);
    final p3 = Offset(w * 0.90, h * 0.20);

    final path = Path()
      ..moveTo(p1.dx, p1.dy)
      ..quadraticBezierTo(w * 0.30, h * 0.60, p2.dx, p2.dy)
      ..quadraticBezierTo(w * 0.70, h * 0.30, p3.dx, p3.dy);

    final dashPaint = Paint()
      ..color = AppColors.primary
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    _drawDashedPath(canvas, path, dashPaint, dashWidth: 6, dashSpace: 4);

    // 节点
    final dot = Paint()..color = AppColors.primary;
    final ring = Paint()..color = Colors.white;
    for (final p in [p1, p2, p3]) {
      canvas.drawCircle(p, 6, ring);
      canvas.drawCircle(p, 4, dot);
    }
  }

  void _drawDashedPath(
    Canvas canvas,
    Path path,
    Paint paint, {
    double dashWidth = 5,
    double dashSpace = 3,
  }) {
    for (final metric in path.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        final extract = metric.extractPath(
          distance,
          (distance + dashWidth).clamp(0, metric.length),
        );
        canvas.drawPath(extract, paint);
        distance += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
