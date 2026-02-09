import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../constants/colors.dart';

/// 잉크가 번진 종이 질감의 배경 효과
///
/// CustomPainter를 사용하여 배경에 불규칙한 잉크 자국을 그림
class InkBackgroundPainter extends CustomPainter {
  final double animationValue;

  InkBackgroundPainter({required this.animationValue});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.fill
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 40);

    // 배경 그라디언트
    final bgGradient = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        InkColors.deepBackground,
        InkColors.surfaceDark,
        InkColors.deepBackground,
      ],
    );

    final bgPaint = Paint()
      ..shader = bgGradient.createShader(
        Rect.fromLTWH(0, 0, size.width, size.height),
      );
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), bgPaint);

    // 잉크 자국들 (불규칙한 원들)
    _drawInkSplatter(canvas, size, paint);
  }

  void _drawInkSplatter(Canvas canvas, Size size, Paint paint) {
    final random = math.Random(42); // 고정된 시드로 일관된 패턴

    // 큰 잉크 자국들
    for (int i = 0; i < 5; i++) {
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height;
      final radius = 80 + random.nextDouble() * 120;

      paint.color = InkColors.accent.withOpacity(
        0.08 + random.nextDouble() * 0.05,
      );
      canvas.drawCircle(Offset(x, y), radius, paint);
    }

    // 중간 크기 잉크 자국들
    for (int i = 0; i < 10; i++) {
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height;
      final radius = 40 + random.nextDouble() * 60;

      paint.color = InkColors.secondary.withOpacity(
        0.03 + random.nextDouble() * 0.04,
      );
      canvas.drawCircle(Offset(x, y), radius, paint);
    }

    // 작은 잉크 방울들
    for (int i = 0; i < 20; i++) {
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height;
      final radius = 10 + random.nextDouble() * 30;

      paint.color = InkColors.highlight.withOpacity(
        0.02 + random.nextDouble() * 0.03,
      );
      canvas.drawCircle(Offset(x, y), radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant InkBackgroundPainter oldDelegate) {
    return false; // 정적 배경이므로 재그리기 불필요
  }
}

/// 잉크 배경 위젯
class InkBackground extends StatelessWidget {
  final Widget child;

  const InkBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // 배경 레이어
        Positioned.fill(
          child: CustomPaint(
            painter: InkBackgroundPainter(animationValue: 1.0),
          ),
        ),
        // 자식 위젯
        child,
      ],
    );
  }
}
