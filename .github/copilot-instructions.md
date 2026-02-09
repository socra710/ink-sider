# Ink-Sider 개발 가이드 (AI 에이전트용)

## 프로젝트 개요

**Ink-Sider**는 잉크가 번진 듯한 다크 모드 스타일의 Flutter 모바일 게임입니다. 부드러운 애니메이션과 종이에 잉크가 스며드는 느낌의 커스텀 비주얼을 특징으로 합니다.

## 아키텍처 & 코드 구조

### 현재 구조

- **main.dart**: 앱 진입점 (`MyApp` 테마/라우팅, `IntroScreen` 첫 화면)
- **미래 구조**: `lib/src/features/`, `lib/src/core/` 등으로 모듈화 계획

### 디자인 시스템

- **색상 팔레트** (모두 헥스값, Material 색상 금지):
  - 깊은 배경: `0xFF0A0E27` (진한 네이비)
  - 주 강조색: `0xFF1A1F3A` (밝은 네이비)
  - 부 강조색: `0xFF0F1228` (가장 어두운 네이비)
  - 텍스트: `Colors.grey[200-400]` (그림자 효과)
- **테마**: `ThemeData(useMaterial3: true, brightness: Brightness.dark)`
- **시각 효과**: 커스텀 Box Shadow, LinearGradient, CustomPaint 잉크 효과

## 핵심 패턴 & 컨벤션

### 애니메이션 패턴

모든 애니메이션은 `TickerProviderStateMixin` + `AnimationController` 사용:

```dart
class _MyScreenState extends State<MyScreen> with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    _controller = AnimationController(duration: Duration(ms: 1500), vsync: this);
    _animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose(); // 필수: 메모리 누수 방지
    super.dispose();
  }
}
```

- `clamp(0, 1)` 사용해 opacity/scale 범위 보장
- `Transform.translate()`, `ScaleTransition`, `FadeTransition` 활용
- `initState()`에서 `await controller.forward()`로 순차 애니메이션 구현

### CustomPaint로 잉크 효과 구현

배경 시각 효과 패턴 (InkBackgroundPainter 참고):

- `paint()`에서 원, 타원 등을 반투명 색상으로 그림
- `.withOpacity()`로 잉크 효과 레이어링
- 정적 배경은 `shouldRepaint()`에서 `false` 반환

### 위젯 구성

- 스크린은 StatefulWidget (예: `IntroScreen`)
- 상태 클래스는 언더스코어 접두사 (예: `_IntroScreenState`)
- 복잡한 UI 섹션은 `Stack` + `Positioned`로 레이어링

## 필수 워크플로우

### 개발 & 테스트

```bash
# Flutter 환경 확인
flutter doctor

# Android 에뮬레이터 실행
flutter emulators --launch Pixel_3a_API_34_extension_level_7_x86_64
flutter run

# Hot reload (코드만 변경, 상태 유지)
r in console

# Hot restart (const 변경, 상태 초기화)
R in console
```

### 애니메이션 디버깅

- AnimatedBuilder에서 `print(_controller.value)` 사용해 진행도 추적
- DevTools Timeline에서 슬로우 모션 테스트
- AnimationController dispose() 처리 확인해 메모리 누수 방지

## 프로젝트 제약사항

1. **모바일 우선**: Android/iOS 먼저, 웹은 차선
2. **다크 모드 전용**: 밝은 테마/Material Design 2 금지
3. **성능**: 무과한 위젯 재빌드 피함, `AnimatedBuilder` 선호
4. **잉크 미학**: 모든 효과는 유기적/손칠이 느낌, 기하학적 금지
5. **상태 관리**: Riverpod @riverpod 제너레이터 방식 사용

## 새 기능 추가 시 파일 구조

```
lib/
├── main.dart           # 앱 루트, 테마, 라우팅
├── screens/
│   ├── intro_screen.dart
│   ├── game_screen.dart
│   └── menu_screen.dart
├── widgets/
│   ├── ink_background.dart
│   └── animated_button.dart
└── animations/
    └── ink_drop_animation.dart
```

## 의존성

- **flutter**: 기본 프레임워크 (Material3 + 애니메이션)
- **cupertino_icons**: iOS 스타일 아이콘 (다크 테마에서 최소 사용)
- **외부 애니메이션 라이브러리 금지**: Flutter 내장 애니메이션 API만 사용

## 주의사항

- ❌ AnimationController dispose() 빠뜨림 → 메모리 누수
- ❌ Material 밝은 색상 사용 → 다크 미학 깨짐
- ❌ 애니메이션마다 전체 위젯 트리 재빌드 → `AnimatedBuilder` 사용
- ❌ 절대 픽셀 위치 → Expanded/Flexible 사용
- ❌ `clamp()` 없이 애니메이션 섞임 → opacity/scale 범위 초과

## 우선순위 (2026-02-09 기준)

1. `IntroScreen` 애니메이션을 재사용 가능한 `InkDropAnimation` 위젯으로 추출
2. 메인 메뉴 화면 버튼 애니메이션 추가
3. 게임 보드 화면 레이아웃 구현
4. 터치 입력 처리 및 게임 상태 머신 추가

---

## AI 시스템 프롬프트 & 템플릿

### 1. 프로젝트 전체 가이드 (System Prompt)

AI 채팅에 먼저 입력하여 AI의 페르소나와 논리 구조 설정:

```
너는 Flutter와 Dart 전문 개발자이자, 온톨로지(Ontology) 기반 게임 설계 전문가야.
우리는 '워드 리라이터'라는 게임을 만들 거야.

핵심 메커니즘:
- 모든 사물은 Entity이며, 이름(name)과 속성(tags)을 가짐
- 스테이지는 텍스트 템플릿이며, 유저가 단어를 교체하면 사물의 속성이 바뀜
- Semantic Engine은 사물의 속성(tags)들을 분석해 물리적/논리적 변화를 계산함
- 최종 상태가 목표(Goal) 태그와 일치하면 클리어

기술 스택:
- Flutter (State Management: Riverpod @riverpod)
- 데이터 구조: JSON 기반의 동적 엔티티 시스템

이제부터 내가 요청하는 모든 코드는 이 온톨로지 규칙을 준수해야 해.
이해했으면 프로젝트 구조부터 잡아보자.
```

### 2. 핵심 데이터 구조 생성 프롬프트

Entity와 SemanticRule 클래스 작성 시 사용:

```
게임의 핵심인 Entity와 SemanticRule 클래스를 Dart로 작성해줘.

Entity는 String name, List<String> tags, String? modifier를 가져야 함.

SemanticRule은 List<String> conditions가 충족되면 apply() 함수를 통해
대상 엔티티의 상태를 변경해야 함.

예: [#열기] 속성과 [#가연성] 속성이 만나면 대상을 [#불타는] 상태로 바꾸는
예시 규칙도 포함해줘.
```

### 3. AI 스테이지 생성 및 판정 프롬프트

서버 또는 AI API 직접 호출 시 사용할 템플릿:

```
유저의 현재 인벤토리 단어는 [인벤토리_리스트]야.
이 단어들 중 하나 이상을 해결책으로 사용하는 스테이지를 JSON 형식으로 생성해줘.

출력 JSON 형식:
{
  "template": "주인공이 {object} 앞에서 {action}하고 있다.",
  "entities": {
    "object": { "name": "철문", "tags": ["#금속", "#단단함"] },
    "action": { "name": "좌절", "tags": ["#부정적"] }
  },
  "goal_condition": "#열림",
  "hint": "뜨거운 열기는 금속을 녹일 수 있습니다."
}
```

### 4. UI 및 인터랙션 프롬프트 (Flutter)

문장 속 단어 클릭/드래그 UI 작성 시 사용:

```
Flutter의 RichText를 사용하여 문장 내 특정 단어만 '버튼'처럼 작동하는 UI를 만들어줘.

WidgetSpan을 사용하여 단어를 감쌀 것.

단어를 클릭하면 하단 인벤토리에 있는 단어 리스트가 팝업으로 뜨고,
선택 시 해당 단어가 교체되는 애니메이션을 포함해줘.

상태 관리는 Riverpod을 사용해서 문장이 실시간으로 업데이트되게 해줘.
```

## VS Code 사용 팁 (Cursor/Copilot용)

### .cursorrules 파일 생성

프로젝트 루트에 `.cursorrules` 파일을 만들고 위의 **시스템 프롬프트**를 저장해두면,
AI가 매번 질문할 때마다 게임의 규칙을 기억한 채로 코드를 작성합니다.

### Context 제공

코드를 작성할 때 **Entity 클래스 파일을 열어두고** 질문하세요.
AI가 클래스 구조를 참조해서 코드를 더 정확하게 만들어줍니다.

### 효율적인 프롬프팅

1. **구체적 요청**: "메인 메뉴 만들어줘" ❌ → "IntroScreen처럼 잉크 떨어지는 애니메이션이 있는 메인 메뉴 스크린 만들어줘" ✅
2. **파일 참조**: Entity 클래스가 있는 파일을 탭으로 열어두기
3. **단계별 작업**: 한 번에 여러 기능 요청하지 말고, 애니메이션 → UI → 상태 관리 순서대로
4. **동시 대화**: 여러 AI 탭 활용해 Entity 구조 설계와 UI 구현을 병렬 진행

---

## 🛠️ 최신 기술 스택 & 라이브러리

### 코드 & 언어

- **Dart 3.x**: Records, Pattern Matching, Sealed Classes 적극 활용
- **Sealed Classes**: 엔티티 상태(Entity State) 정의 시 강타입 달성

### 상태 관리

- **Riverpod** (주요): `@riverpod` 제너레이터 방식 활용
  ```dart
  @riverpod
  Future<List<Stage>> availableStages(AvailableStagesRef ref) async {
    return await ref.watch(stageRepositoryProvider).fetchStages();
  }
  ```
- `StateNotifierProvider` 복잡한 상태 로직용

### AI 연동

- **google_generative_ai**: Gemini 2.5 Flash 이상 모델 타겟
- 스테이지 생성, 문장 분석, 시맨틱 검증 용도

### 로컬 DB & 캐싱

- **Isar** (권장): 빠른 성능, JSON 호환성
- **Hive** (대안): 경량, 간단한 스키마
- 용도: 스테이지 로컬 캐시, 단어 인벤토리, 진행 상태

### 네트워킹 & 직렬화

- **dio**: HTTP 클라이언트
- **freezed** + **json_serializable**: 타입 안전 JSON 변환

---

## 📁 최신 폴더 구조 (Feature-First Layered Architecture)

```
lib/
├── src/
│   ├── features/                    # 기능별 독립 모듈
│   │   ├── auth/                    # 인증 (선택) - 구글, 익명 로그인
│   │   │   ├── data/
│   │   │   │   ├── network/
│   │   │   │   ├── local/
│   │   │   │   └── models/
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   └── repositories/
│   │   │   └── presentation/
│   │   │       ├── controllers/     # Riverpod providers
│   │   │       └── screens/
│   │   │
│   │   ├── library/                 # 스테이지 진행 & 문장 렌더링
│   │   │   ├── data/
│   │   │   ├── domain/
│   │   │   │   ├── entities/        # Stage, Sentence 엔티티
│   │   │   │   └── services/        # SemanticEngine
│   │   │   └── presentation/
│   │   │       ├── widgets/         # 문장 렌더링, 단어 하이라이트
│   │   │       └── screens/
│   │   │
│   │   ├── inventory/               # 단어 카드, 추출/주입 로직
│   │   │   ├── data/
│   │   │   ├── domain/
│   │   │   │   └── entities/        # Word, WordCard
│   │   │   └── presentation/
│   │   │
│   │   └── editor/                  # 유저 생성 콘텐츠 (UGC)
│   │       ├── data/
│   │       └── presentation/
│   │
│   ├── core/                        # 공통 인프라
│   │   ├── constants/               # 앱 전역 상수
│   │   │   ├── colors.dart          # 컬러 팔레트
│   │   │   ├── typography.dart      # 폰트, 텍스트 스타일
│   │   │   └── durations.dart       # 애니메이션 지속시간
│   │   │
│   │   ├── theme/                   # Material 3 테마
│   │   │   ├── app_theme.dart
│   │   │   └── color_scheme.dart
│   │   │
│   │   ├── widgets/                 # 공용 위젯
│   │   │   ├── ink_splatter_background.dart
│   │   │   ├── ink_button.dart
│   │   │   └── animated_ink_text.dart
│   │   │
│   │   └── extensions/              # 유틸리티 확장
│   │       ├── context_extensions.dart
│   │       └── string_extensions.dart
│   │
│   ├── shared/                      # 도메인 간 공용 모델
│   │   ├── entities/
│   │   │   ├── entity.dart          # 게임에서의 "사물"
│   │   │   ├── word.dart
│   │   │   └── stage.dart
│   │   │
│   │   ├── exceptions/
│   │   └── typedef.dart             # 타입 별칭
│   │
│   ├── router/
│   │   └── app_router.dart          # Go_router 또는 Beamer 라우팅
│   │
│   ├── providers.dart               # 전역 Riverpod 프로바이더 모음
│   └── app.dart                     # 메인 앱 설정 위젯
│
├── main.dart                        # Dart 진입점
└── main_dev.dart                    # 개발 환경 진입점 (선택)
```

---

## 🎨 Material 3 디자인 지침

### 기본 설정

- **useMaterial3: true** 필수
- **brightness: Brightness.dark** (다크 모드 기본)
- **다이나믹 컬러** 선택: `ColorScheme.fromSeed()` 또는 수동 설정

### 컬러 팔레트

- **Seed Color**: `#1A1A1A` (깊은 잉크색)
- **Primary**: `#E0E0E0` (잉크 위 종이 같은 연한 회색)
- **Secondary**: `#4A90E2` (신비로운 푸른 빛 잉크)
- **Surface**: `#252525` (아주 어두운 회색)
- **Error**: `#FF4444` (경고 색상용)

### 컴포넌트 활용

- **Card**: `elevation: 0`, 커스텀 `borderRadius`로 비정형성 표현
- **FilledButton.tonal**: 주요 액션, 톤다운 스타일
- **OutlinedButton**: 보조 액션
- **NavigationBar**: 다중 탭 네비게이션
- **AlertDialog**: 콘텐츠 승인 시 사용

### Typography

- **Display**: 신비로운 느낌 Serif 서체 (예: Noto Serif)
- **Headline / Body**: Pretendard 또는 Roboto (가독성)
- **Label**: 작은 버튼 텍스트용

---

## 🚀 AI에게 던질 첫 번째 설정 프롬프트

VS Code 채팅창에 아래 내용을 복사해 넣으세요:

```
Ink-Sider 프로젝트를 시작할 거야. 다음 지침을 지켜줘.

1. 폴더 구조: src/features 중심의 Layered Architecture로 설계해.
   - auth, library, inventory, editor 모듈로 나누기
   - core/ 에는 공용 위젯, 테마, 상수 배치
   - shared/ 에는 도메인 간 공용 엔티티 배치

2. 상태 관리: Riverpod @riverpod 제너레이터 방식만 사용해.
   - StateNotifierProvider는 복잡한 상태 로직용만
   - Repository 패턴으로 데이터 레이어 분리

3. 테마: Material 3 다크 테마 적용
   - Seed Color: #1A1A1A (깊은 잉크)
   - Primary: #E0E0E0, Secondary: #4A90E2
   - Font: Noto Serif (Display) + Pretendard (Body)

4. 코드 스타일:
   - Dart 3 Sealed 클래스로 엔티티 상태 정의 (State 패턴)
   - freezed + json_serializable로 타입 안전 JSON 변환
   - const 생성자 적극 활용

5. UI 연출: '잉크가 번지는 듯한' 느낌
   - BorderRadius를 비정형적으로 설계 (예: 12, 14, 16 혼용)
   - CustomPaint로 배경에 잉크 효과 추가
   - 그림자는 BlurStyle.outer로 부드럽게

이제부터 모든 코드는 위 지침을 따라줘.
```

---

## 🎨 Material 3 테마 예시 코드

다음과 같이 `src/core/theme/app_theme.dart` 파일을 작성하세요:

```dart
// src/core/theme/app_theme.dart

import 'package:flutter/material.dart';

final class AppTheme {
  static ThemeData get darkTheme {
    const seedColor = Color(0xFF1A1A1A);
    final colorScheme = ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: Brightness.dark,
      primary: const Color(0xFFE0E0E0),      // 잉크 위 종이 같은 연한 회색
      onPrimary: const Color(0xFF0A0E27),    // 텍스트 (다크)
      secondary: const Color(0xFF4A90E2),    // 신비로운 푸른 잉크
      surface: const Color(0xFF252525),      // 매우 어두운 배경
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,

      // Typography
      textTheme: const TextTheme(
        displayMedium: TextStyle(
          fontFamily: 'NotoSerif',
          fontSize: 44,
          fontWeight: FontWeight.bold,
          letterSpacing: 0,
        ),
        headlineMedium: TextStyle(
          fontFamily: 'Pretendard',
          fontSize: 28,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: TextStyle(
          fontFamily: 'Pretendard',
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
        bodyMedium: TextStyle(
          fontFamily: 'Pretendard',
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
        labelMedium: TextStyle(
          fontFamily: 'Pretendard',
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),

      // Card Theme
      cardTheme: CardTheme(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        color: colorScheme.surface,
      ),

      // Button Themes
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colorScheme.secondary,
          side: BorderSide(color: colorScheme.secondary),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),

      // Navigation
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colorScheme.surface,
        indicatorColor: colorScheme.secondary,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(fontFamily: 'Pretendard', fontSize: 12);
          }
          return const TextStyle(fontFamily: 'Pretendard', fontSize: 12);
        }),
      ),

      // InputDecoration
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surface,
        contentPadding: const EdgeInsets.all(16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        hintStyle: TextStyle(
          fontFamily: 'Pretendard',
          color: Colors.grey[600],
        ),
      ),
    );
  }
}
```

### 사용 방법

`lib/src/app.dart` 또는 `lib/main.dart`에서:

```dart
import 'package:flutter/material.dart';
import 'src/core/theme/app_theme.dart';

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
      home: const HomeScreen(),
    );
  }
}
```
