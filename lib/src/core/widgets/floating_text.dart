import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../constants/colors.dart';

/// 배경에 떠다니는 글자 파편
///
/// 한글 자모와 영문 글자들이 느리게 흐르며 잉크 번짐 효과를 연출
class FloatingText extends StatefulWidget {
  const FloatingText({super.key});

  @override
  State<FloatingText> createState() => _FloatingTextState();
}

class _FloatingTextState extends State<FloatingText>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<_FloatingLetter> _letters = [];

  @override
  void initState() {
    super.initState();

    // 20초 주기로 순환하는 애니메이션
    _controller = AnimationController(
      duration: const Duration(seconds: 20),
      vsync: this,
    )..repeat();

    // 떠다니는 글자들 초기화
    _initializeLetters();
  }

  void _initializeLetters() {
    final random = math.Random(123); // 고정 시드
    final letters = [
      'ㄱ',
      'ㄴ',
      'ㄷ',
      'ㄹ',
      'ㅁ',
      'ㅂ',
      'ㅅ',
      'ㅇ',
      'ㅈ',
      'ㅊ',
      'ㅋ',
      'ㅌ',
      'ㅍ',
      'ㅎ',
      'ㅏ',
      'ㅓ',
      'ㅗ',
      'ㅜ',
      'ㅡ',
      'ㅣ',
      'A',
      'B',
      'I',
      'N',
      'K',
      'S',
      'D',
      'E',
      'R',
      '書',
      '言',
      '文',
      '字',
    ];

    // 화면에 흩뿌려질 글자들 생성
    for (int i = 0; i < 25; i++) {
      _letters.add(
        _FloatingLetter(
          char: letters[random.nextInt(letters.length)],
          startX: random.nextDouble(),
          startY: random.nextDouble(),
          speed: 0.3 + random.nextDouble() * 0.7,
          size: 20 + random.nextDouble() * 40,
          opacity: 0.05 + random.nextDouble() * 0.1,
          drift: random.nextDouble() * 0.2 - 0.1,
        ),
      );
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
          painter: _FloatingTextPainter(
            letters: _letters,
            animationValue: _controller.value,
          ),
          size: Size.infinite,
        );
      },
    );
  }
}

/// 떠다니는 글자 데이터 클래스
class _FloatingLetter {
  final String char;
  final double startX;
  final double startY;
  final double speed;
  final double size;
  final double opacity;
  final double drift; // 좌우 흔들림

  _FloatingLetter({
    required this.char,
    required this.startX,
    required this.startY,
    required this.speed,
    required this.size,
    required this.opacity,
    required this.drift,
  });
}

/// 떠다니는 글자를 그리는 CustomPainter
class _FloatingTextPainter extends CustomPainter {
  final List<_FloatingLetter> letters;
  final double animationValue;

  _FloatingTextPainter({required this.letters, required this.animationValue});

  @override
  void paint(Canvas canvas, Size size) {
    for (final letter in letters) {
      // 수직 이동 (위로 서서히 올라감)
      final progress = (animationValue * letter.speed) % 1.0;
      final y = size.height * (letter.startY + progress);

      // 수평 드리프트 (좌우로 살짝 흔들림)
      final driftOffset =
          math.sin(progress * math.pi * 4) * letter.drift * size.width;
      final x = size.height * letter.startX + driftOffset;

      // 화면을 벗어나면 스킵
      if (y < -letter.size || y > size.height + letter.size) continue;

      // 텍스트 페인터
      final textPainter = TextPainter(
        text: TextSpan(
          text: letter.char,
          style: TextStyle(
            fontSize: letter.size,
            color: InkColors.textSecondary.withOpacity(letter.opacity),
            fontWeight: FontWeight.w300,
          ),
        ),
        textDirection: TextDirection.ltr,
      );

      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(x - textPainter.width / 2, y - textPainter.height / 2),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _FloatingTextPainter oldDelegate) {
    return animationValue != oldDelegate.animationValue;
  }
}
