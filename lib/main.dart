import 'package:flutter/material.dart';
import 'src/core/theme/app_theme.dart';
import 'src/features/home/presentation/main_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ink-Sider',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const MainScreen(),
    );
  }
}

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen>
    with TickerProviderStateMixin {
  late AnimationController _dropController;
  late AnimationController _logoController;
  late Animation<Offset> _dropAnimation;
  late Animation<double> _logoFadeAnimation;
  late Animation<double> _logoScaleAnimation;

  @override
  void initState() {
    super.initState();

    // 잉크 방울 떨어지는 애니메이션 (0.0 - 1.5초)
    _dropController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _dropAnimation = Tween<Offset>(
      begin: const Offset(0, 0),
      end: const Offset(0, 3),
    ).animate(CurvedAnimation(parent: _dropController, curve: Curves.easeIn));

    // 로고 등장 애니메이션 (0.8초 - 2.5초)
    _logoController = AnimationController(
      duration: const Duration(milliseconds: 1700),
      vsync: this,
    );

    _logoFadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.easeInOut),
    );

    _logoScaleAnimation = Tween<double>(begin: 0.5, end: 1).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.easeOutBack),
    );

    // 순차 애니메이션 실행
    _playAnimation();
  }

  void _playAnimation() async {
    await _dropController.forward();
    _logoController.forward();
  }

  @override
  void dispose() {
    _dropController.dispose();
    _logoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFF0A0E27),
              const Color(0xFF1A1F3A),
              const Color(0xFF0F1228),
            ],
          ),
        ),
        child: Stack(
          children: [
            // 배경 잉크 효과
            Positioned.fill(
              child: CustomPaint(painter: InkBackgroundPainter()),
            ),
            // 중앙 콘텐츠
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // 잉 글자와 잉크 방울
                  SizedBox(
                    height: 200,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // '잉' 글자
                        Text(
                          '잉',
                          style: TextStyle(
                            fontSize: 120,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[300],
                            letterSpacing: 2,
                            shadows: [
                              Shadow(
                                color: Colors.black.withOpacity(0.8),
                                blurRadius: 10,
                                offset: const Offset(2, 2),
                              ),
                            ],
                          ),
                        ),
                        // 떨어지는 잉크 방울
                        AnimatedBuilder(
                          animation: _dropAnimation,
                          builder: (context, child) {
                            return Transform.translate(
                              offset: Offset(0, 80 * _dropController.value),
                              child: child,
                            );
                          },
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // 큰 잉크 방울
                              ClipOval(
                                child: Container(
                                  width: 16,
                                  height: 20,
                                  decoration: BoxDecoration(
                                    color: Colors.grey[400],
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.6),
                                        blurRadius: 8,
                                        spreadRadius: 2,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              // 작은 물감 흔적
                              Opacity(
                                opacity:
                                    0.6 *
                                    (1 - _dropController.value.clamp(0, 1)),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      width: 4,
                                      height: 6,
                                      decoration: BoxDecoration(
                                        color: Colors.grey[400],
                                        borderRadius: BorderRadius.circular(2),
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    Container(
                                      width: 3,
                                      height: 5,
                                      decoration: BoxDecoration(
                                        color: Colors.grey[400],
                                        borderRadius: BorderRadius.circular(1),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 60),
                  // 'Ink-Sider' 로고
                  ScaleTransition(
                    scale: _logoScaleAnimation,
                    child: FadeTransition(
                      opacity: _logoFadeAnimation,
                      child: Column(
                        children: [
                          Text(
                            'Ink-Sider',
                            style: TextStyle(
                              fontSize: 48,
                              fontWeight: FontWeight.w900,
                              color: Colors.grey[200],
                              letterSpacing: 4,
                              shadows: [
                                Shadow(
                                  color: Colors.black.withOpacity(0.9),
                                  blurRadius: 15,
                                  offset: const Offset(3, 3),
                                ),
                                Shadow(
                                  color: Colors.grey[700]!.withOpacity(0.5),
                                  blurRadius: 8,
                                  offset: const Offset(1, 1),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          Container(
                            height: 2,
                            width: 200,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Colors.transparent,
                                  Colors.grey[500]!,
                                  Colors.transparent,
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // 하단 텍스트
            Positioned(
              bottom: 50,
              left: 0,
              right: 0,
              child: FadeTransition(
                opacity: ReverseAnimation(_logoFadeAnimation),
                child: Center(
                  child: Text(
                    'Touch to start',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[500],
                      letterSpacing: 2,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 배경에 렌더링할 잉크 효과 페인터
class InkBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.grey[800]!.withOpacity(0.15)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    // 왼쪽 상단 잉크 얼룩
    canvas.drawCircle(
      Offset(size.width * 0.1, size.height * 0.15),
      50,
      paint
        ..style = PaintingStyle.fill
        ..color = Colors.grey[900]!.withOpacity(0.1),
    );

    // 오른쪽 하단 잉크 얼룩
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width * 0.85, size.height * 0.85),
        width: 120,
        height: 80,
      ),
      paint..color = Colors.grey[800]!.withOpacity(0.08),
    );

    // 작은 잉크 점들
    final smallPaint = Paint()
      ..color = Colors.grey[700]!.withOpacity(0.06)
      ..style = PaintingStyle.fill;

    for (int i = 0; i < 5; i++) {
      canvas.drawCircle(
        Offset(
          size.width * (0.2 + i * 0.15),
          size.height * (0.3 + (i % 2) * 0.4),
        ),
        15 + (i * 5).toDouble(),
        smallPaint,
      );
    }
  }

  @override
  bool shouldRepaint(InkBackgroundPainter oldDelegate) => false;
}
