import 'package:flutter/material.dart';

/// Ink-Sider 전용 색상 팔레트
///
/// 잉크가 번진 종이 질감의 다크 테마를 구현하기 위한 색상 정의
class InkColors {
  InkColors._(); // private constructor

  // ========== 배경 ==========
  /// 깊은 배경 - 진한 네이비 (가장 어두운 레이어)
  static const deepBackground = Color(0xFF0A0E27);

  /// Surface - 어두운 회색 (카드, 패널 등)
  static const surface = Color(0xFF252525);

  /// 부 강조색 - 가장 어두운 네이비
  static const surfaceDark = Color(0xFF0F1228);

  // ========== 강조색 ==========
  /// Primary - 연한 회색 (종이 위의 텍스트)
  static const primary = Color(0xFFE0E0E0);

  /// Secondary - 신비로운 푸른 잉크
  static const secondary = Color(0xFF4A90E2);

  /// Accent - 밝은 네이비
  static const accent = Color(0xFF1A1F3A);

  // ========== 텍스트 ==========
  /// 주요 텍스트 색상
  static const textPrimary = Color(0xFFE0E0E0);

  /// 보조 텍스트 색상
  static const textSecondary = Color(0xFFB0B0B0);

  /// 힌트 텍스트 색상
  static const textHint = Color(0xFF707070);

  /// 비활성 텍스트
  static const textDisabled = Color(0xFF505050);

  // ========== 특수 효과 ==========
  /// 잉크 방울 색상
  static const inkDrop = Color(0xFF0A0A0A);

  /// 깊은 그림자 (푸른 빛이 도는 검정)
  static const shadow = Color(0xFF0A0E27);

  /// 밝은 강조 (잉크 반짝임 효과)
  static const highlight = Color(0xFF6AB0F3);

  /// 오류 색상
  static const error = Color(0xFFFF4444);

  /// 성공 색상
  static const success = Color(0xFF4CAF50);

  // ========== 투명도 변형 ==========
  /// 잉크 번짐 효과를 위한 투명도 레벨
  static const double opacityHeavy = 0.87;
  static const double opacityMedium = 0.60;
  static const double opacityLight = 0.38;
  static const double opacityVeryLight = 0.12;
}
