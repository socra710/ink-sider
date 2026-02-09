import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/colors.dart';
import '../../../core/widgets/ink_background.dart';
import '../../../core/widgets/floating_text.dart';
import '../../../core/widgets/ink_drop_animation.dart';

/// Ink-Sider 메인 화면
///
/// 잉크가 번진 배경 위에 떠다니는 로고와 메뉴 버튼들로 구성
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _floatingController;
  late Animation<double> _floatingAnimation;

  int _onlineLibrarians = 0;

  @override
  void initState() {
    super.initState();

    // 로고가 물 위에 떠 있는 듯한 애니메이션 (3초 주기)
    _floatingController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);

    _floatingAnimation = Tween<double>(begin: -8.0, end: 8.0).animate(
      CurvedAnimation(parent: _floatingController, curve: Curves.easeInOut),
    );

    // 온라인 사서 수 시뮬레이션 (실제로는 서버에서 가져올 데이터)
    _simulateOnlineCount();
  }

  void _simulateOnlineCount() async {
    await Future.delayed(const Duration(milliseconds: 500));
    if (mounted) {
      setState(() {
        _onlineLibrarians = 42 + (DateTime.now().minute % 10);
      });
    }
  }

  @override
  void dispose() {
    _floatingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      body: InkBackground(
        child: Stack(
          children: [
            // 떠다니는 글자 파편들
            const Positioned.fill(child: FloatingText()),

            // 메인 컨텐츠
            SafeArea(
              child: Column(
                children: [
                  const Spacer(flex: 2),

                  // 중앙 로고 섹션
                  _buildLogoSection(screenSize),

                  const Spacer(flex: 1),

                  // 메뉴 버튼들
                  _buildMenuButtons(context),

                  const Spacer(flex: 2),

                  // 하단 정보
                  _buildFooterInfo(),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 로고 섹션 (Floating 애니메이션 + 잉크 방울)
  Widget _buildLogoSection(Size screenSize) {
    return AnimatedBuilder(
      animation: _floatingAnimation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _floatingAnimation.value),
          child: child,
        );
      },
      child: SizedBox(
        height: 200,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // 잉크 방울 애니메이션
            Positioned.fill(
              child: InkDropAnimation(
                startPosition: Offset(screenSize.width / 2, 120),
                color: InkColors.inkDrop,
              ),
            ),

            // 로고 텍스트
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 한글 로고
                Text(
                  '잉-사이더',
                  style: GoogleFonts.notoSerif(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: InkColors.textPrimary,
                    letterSpacing: 2,
                    shadows: [
                      Shadow(
                        color: InkColors.shadow.withOpacity(0.5),
                        offset: const Offset(0, 4),
                        blurRadius: 12,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 8),

                // 영문 로고
                Text(
                  'INK-SIDER',
                  style: GoogleFonts.notoSerif(
                    fontSize: 16,
                    fontWeight: FontWeight.w300,
                    color: InkColors.textSecondary,
                    letterSpacing: 4,
                  ),
                ),

                const SizedBox(height: 16),

                // 서브타이틀
                Text(
                  '단어로 세계를 다시 쓰다',
                  style: GoogleFonts.notoSans(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: InkColors.textSecondary.withOpacity(0.7),
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// 메뉴 버튼들
  Widget _buildMenuButtons(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 48),
      child: Column(
        children: [
          _buildMenuButton(
            context: context,
            title: '입장',
            subtitle: '새로운 이야기를 시작하세요',
            icon: Icons.auto_stories_outlined,
            onTap: () {
              // TODO: 스테이지 선택 화면으로 이동
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('스테이지 선택 화면 (구현 예정)')),
              );
            },
          ),

          const SizedBox(height: 16),

          _buildMenuButton(
            context: context,
            title: '보관함',
            subtitle: '수집한 단어들을 확인하세요',
            icon: Icons.inventory_2_outlined,
            onTap: () {
              // TODO: 단어 보관함 화면으로 이동
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('보관함 화면 (구현 예정)')));
            },
          ),

          const SizedBox(height: 16),

          _buildMenuButton(
            context: context,
            title: '설정',
            subtitle: '게임 환경을 조정하세요',
            icon: Icons.settings_outlined,
            onTap: () {
              // TODO: 설정 화면으로 이동
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('설정 화면 (구현 예정)')));
            },
          ),
        ],
      ),
    );
  }

  /// 개별 메뉴 버튼
  Widget _buildMenuButton({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: InkColors.surface.withOpacity(0.6),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: InkColors.textHint.withOpacity(0.2),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: InkColors.shadow.withOpacity(0.3),
                offset: const Offset(0, 4),
                blurRadius: 12,
              ),
            ],
          ),
          child: Row(
            children: [
              // 아이콘
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: InkColors.accent.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: InkColors.secondary, size: 28),
              ),

              const SizedBox(width: 16),

              // 텍스트
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.notoSerif(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: InkColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: GoogleFonts.notoSans(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: InkColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),

              // 화살표
              Icon(
                Icons.arrow_forward_ios,
                color: InkColors.textHint,
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 하단 정보 (온라인 사서 수 등)
  Widget _buildFooterInfo() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.people_outline, color: InkColors.secondary, size: 16),
          const SizedBox(width: 8),
          Text(
            _onlineLibrarians > 0
                ? '현재 $_onlineLibrarians명의 사서가 접속 중'
                : '연결 중...',
            style: GoogleFonts.notoSans(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: InkColors.textSecondary.withOpacity(0.7),
            ),
          ),
        ],
      ),
    );
  }
}
