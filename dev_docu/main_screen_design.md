# 메인 화면 설계 (Main Screen Design)

## 1. 메인 화면 구성 요소 (Wireframe)

### 배경 (Background)

- 단순한 검은색이 아니라, 미세하게 잉크 자국이 번진 종이 질감의 다크 테마
- 배경에 아주 느리게 떠다니는 희미한 글자 파편들 (Floating Text)
- Material 3 Surface 컬러 기반 (`#252525`)

### 중앙 로고 (Identity)

- "잉-사이더" (한글) 혹은 "Ink-Sider" (영문)
- '잉' 자의 이응(ㅇ)에서 잉크 방울이 주기적으로 뚝 떨어지는 애니메이션
- 로고 자체가 물 위에 떠 있는 것처럼 부드럽게 위아래로 움직임 (Floating Animation)

### 메뉴 버튼 (M3 스타일)

1. **입장 (Entry)**: 스테이지 선택 및 진행
2. **보관함 (Archives)**: 내가 수집한 단어들 확인
3. **설정 (Settings)**: 오디오 및 환경 설정

### 하단 정보

- 현재 접속 중인 다른 '사서' 수 (실시간 서버 연결 느낌)
- 버전 정보 또는 게임 진행 상태

---

## 2. VS Code AI를 위한 구체적인 프롬프트

```
Ink-Sider의 메인 화면(MainScreen)을 Flutter로 작성해줘.

지침:

Material 3 적용: Scaffold와 FilledButton.tonal을 사용해.

애니메이션: AnimationController를 사용하여 중앙 로고가 마치 물 위에 떠 있는 것처럼
부드럽게 위아래로 움직이게(Floating) 해줘.

배경 효과: Stack을 사용하여 배경에 아주 연한 회색으로 무작위 단어들이 천천히 흐르는
효과(SingleChildScrollView 또는 CustomPainter 활용)를 넣어줘.

버튼 스타일: 버튼들은 테두리가 약간 불규칙한 잉크 자국 같은 모양이면 좋겠어.

파일 경로: lib/src/features/home/presentation/main_screen.dart에 생성해줘.
```

---

## 3. 핵심 연출 코드 (CustomPaint 팁)

로고에서 잉크가 떨어지는 연출을 위한 CustomPainter 예시:

```dart
// 잉크 방울 애니메이션을 위한 CustomPainter 예시
class InkDropPainter extends CustomPainter {
  final double animationValue;
  InkDropPainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.fill;

    // animationValue에 따라 원의 위치와 크기가 변하며 떨어지는 로직
    canvas.drawCircle(
      Offset(size.width / 2, size.height * animationValue),
      5 + (animationValue * 3),
      paint
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
```

---

## 4. 디자인 포인트: "잉크의 깊이"

### Shadow (그림자)

- 위젯 뒤에 그림자를 줄 때 `Colors.black45` 대신 아주 짙은 푸른색이나 보라색이 섞인 검정을 사용
- 오컬트적인 깊이감 연출
- 예: `Color(0xFF0A0E27)`, `Color(0xFF1A1F3A)`

### Font (폰트)

**추천 조합:**

- **한글**: 'Nanum Myeongjo' - 정갈하면서도 서늘한 도서관 느낌
- **영문**: 'Crimson Text' - 클래식한 세리프체
- **대안**: 'Noto Serif' (한영 통합)

**Google Fonts 추가 방법:**

```yaml
# pubspec.yaml
dependencies:
  google_fonts: ^6.1.0
```

```dart
// 사용 예시
import 'package:google_fonts/google_fonts.dart';

Text(
  '잉-사이더',
  style: GoogleFonts.nanumMyeongjo(
    fontSize: 48,
    fontWeight: FontWeight.bold,
    color: const Color(0xFFE0E0E0),
  ),
)
```

---

## 5. 구현 체크리스트

- [ ] `lib/src/features/home/` 폴더 구조 생성
- [ ] `main_screen.dart` 기본 Scaffold 구성
- [ ] Material 3 테마 적용 확인
- [ ] 배경 잉크 효과 CustomPainter 구현
- [ ] 떠다니는 글자 애니메이션 (Floating Text)
- [ ] 중앙 로고 Floating 애니메이션
- [ ] 잉크 방울 떨어지는 애니메이션
- [ ] 메뉴 버튼 3개 배치 (FilledButton.tonal)
- [ ] 버튼 커스텀 스타일 (잉크 자국 느낌)
- [ ] 하단 정보 표시 (사서 수 등)
- [ ] 애니메이션 dispose 처리 확인

---

## 6. 파일 구조

```
lib/
├── src/
│   ├── features/
│   │   └── home/
│   │       ├── presentation/
│   │       │   ├── main_screen.dart         # 메인 화면
│   │       │   └── widgets/
│   │       │       ├── ink_background.dart  # 배경 효과
│   │       │       ├── floating_logo.dart   # 로고 애니메이션
│   │       │       ├── ink_drop.dart        # 잉크 방울
│   │       │       └── menu_button.dart     # 커스텀 버튼
│   │       └── domain/
│   └── core/
│       ├── theme/
│       │   └── app_theme.dart               # Material 3 테마
│       └── constants/
│           ├── colors.dart
│           └── typography.dart
└── main.dart
```

---

## 7. 애니메이션 타이밍

| 요소          | Duration | Curve     | Repeat         |
| ------------- | -------- | --------- | -------------- |
| 로고 Floating | 3초      | easeInOut | 무한 (reverse) |
| 잉크 방울     | 2초      | easeIn    | 3초마다        |
| 배경 글자     | 20초     | linear    | 무한           |
| 버튼 Hover    | 200ms    | easeOut   | -              |

---

## 8. 색상 팔레트 (Ink-Sider 전용)

```dart
class InkColors {
  // 배경
  static const deepBackground = Color(0xFF0A0E27);    // 깊은 네이비
  static const surface = Color(0xFF252525);            // 어두운 회색

  // 강조
  static const primary = Color(0xFFE0E0E0);           // 연한 회색 (종이)
  static const secondary = Color(0xFF4A90E2);         // 신비로운 푸른 잉크
  static const accent = Color(0xFF1A1F3A);            // 밝은 네이비

  // 텍스트
  static const textPrimary = Color(0xFFE0E0E0);
  static const textSecondary = Color(0xFFB0B0B0);
  static const textHint = Color(0xFF707070);

  // 특수 효과
  static const inkDrop = Color(0xFF0A0A0A);           // 잉크 방울
  static const shadow = Color(0xFF0A0E27);            // 깊은 그림자
}
```

---

## 9. 다음 단계

1. **Material 3 테마 파일 작성** (`app_theme.dart`)
2. **메인 화면 구현** (`main_screen.dart`)
3. **커스텀 위젯 분리** (배경, 로고, 버튼)
4. **애니메이션 테스트** (성능 확인)
5. **폰트 적용** (Google Fonts)
6. **라우팅 설정** (`go_router` 또는 기본 라우팅)

---

**작성일**: 2026년 2월 9일  
**버전**: 1.0  
**상태**: 초안 완료, 구현 대기
