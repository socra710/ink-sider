import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../constants/colors.dart';

/// 잉크 방울이 떨어지는 애니메이션
///
/// 로고 아래에서 주기적으로 물방울이 떨어지는 효과
class InkDropAnimation extends StatefulWidget {
  /// 잉크 방울이 떨어질 시작 위치
  final Offset startPosition;

  /// 잉크 방울의 색상
  final Color color;

  /// 애니메이션 지속 시간
  final Duration duration;

  /// 반복 여부
  final bool repeat;

  /// 반복 간격
  final Duration repeatInterval;

  const InkDropAnimation({
    super.key,
    required this.startPosition,
    this.color = InkColors.inkDrop,
    this.duration = const Duration(milliseconds: 2000),
    this.repeat = true,
    this.repeatInterval = const Duration(seconds: 3),
  });

  @override
  State<InkDropAnimation> createState() => _InkDropAnimationState();
}

class _InkDropAnimationState extends State<InkDropAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fallAnimation;
  late Animation<double> _sizeAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(duration: widget.duration, vsync: this);

    // 떨어지는 애니메이션 (가속)
    _fallAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    // 크기 애니메이션 (떨어지면서 커짐)
    _sizeAnimation = Tween<double>(begin: 3.0, end: 8.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.7, curve: Curves.easeOut),
      ),
    );

    // 투명도 애니메이션 (떨어지면서 흐려짐)
    _opacityAnimation = Tween<double>(begin: 0.8, end: 0.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.3, 1.0, curve: Curves.easeOut),
      ),
    );

    _startAnimation();
  }

  void _startAnimation() async {
    if (!widget.repeat) {
      await _controller.forward();
      return;
    }

    // 반복 애니메이션
    while (mounted) {
      await _controller.forward();
      await Future.delayed(widget.repeatInterval - widget.duration);
      _controller.reset();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          painter: _InkDropPainter(
            startPosition: widget.startPosition,
            progress: _fallAnimation.value,
            size: _sizeAnimation.value,
            opacity: _opacityAnimation.value,
            color: widget.color,
          ),
        );
      },
    );
  }
}

/// 잉크 방울을 그리는 CustomPainter
class _InkDropPainter extends CustomPainter {
  final Offset startPosition;
  final double progress;
  final double size;
  final double opacity;
  final Color color;

  _InkDropPainter({
    required this.startPosition,
    required this.progress,
    required this.size,
    required this.opacity,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size canvasSize) {
    if (opacity <= 0) return;

    // 물방울이 떨어지는 거리 (화면 높이의 30%)
    final maxFallDistance = canvasSize.height * 0.3;
    final currentY = startPosition.dy + (maxFallDistance * progress);

    // 물방울 그리기
    final paint = Paint()
      ..color = color.withOpacity(opacity)
      ..style = PaintingStyle.fill
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, size * 0.5);

    // 타원형 물방울 (떨어질 때 늘어남)
    final ovalRect = Rect.fromCenter(
      center: Offset(startPosition.dx, currentY),
      width: size,
      height: size * (1 + progress * 0.5), // 떨어지면서 세로로 늘어남
    );

    canvas.drawOval(ovalRect, paint);

    // 떨어진 후 퍼지는 효과 (progress > 0.85)
    if (progress > 0.85) {
      final splashProgress = (progress - 0.85) / 0.15;
      final splashRadius = size * (1 + splashProgress * 3);
      final splashPaint = Paint()
        ..color = color.withOpacity(opacity * (1 - splashProgress))
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, size);

      canvas.drawCircle(
        Offset(startPosition.dx, currentY),
        splashRadius,
        splashPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _InkDropPainter oldDelegate) {
    return progress != oldDelegate.progress ||
        size != oldDelegate.size ||
        opacity != oldDelegate.opacity;
  }
}
