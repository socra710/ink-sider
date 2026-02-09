import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/colors.dart';

/// Ink-Sider의 Material 3 기반 다크 테마
///
/// 잉크가 번진 종이 질감을 표현하는 커스텀 다크 테마
final class AppTheme {
  AppTheme._(); // private constructor

  /// 다크 테마 정의
  static ThemeData get darkTheme {
    final colorScheme = ColorScheme.dark(
      // 기본 색상
      primary: InkColors.primary,
      onPrimary: InkColors.deepBackground,
      primaryContainer: InkColors.accent,
      onPrimaryContainer: InkColors.textPrimary,

      // 보조 색상
      secondary: InkColors.secondary,
      onSecondary: InkColors.deepBackground,
      secondaryContainer: InkColors.accent,
      onSecondaryContainer: InkColors.textPrimary,

      // Surface
      surface: InkColors.surface,
      onSurface: InkColors.textPrimary,
      surfaceContainerHighest: InkColors.surfaceDark,

      // 배경
      background: InkColors.deepBackground,
      onBackground: InkColors.textPrimary,

      // 기타
      error: InkColors.error,
      onError: InkColors.textPrimary,
      outline: InkColors.textHint,
      shadow: InkColors.shadow,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,

      // Scaffold
      scaffoldBackgroundColor: InkColors.deepBackground,

      // Typography - 정갈하면서도 서늘한 도서관 느낌
      textTheme: TextTheme(
        // Display - 대형 타이틀 (로고 등)
        displayLarge: GoogleFonts.notoSerif(
          fontSize: 57,
          fontWeight: FontWeight.w400,
          letterSpacing: -0.25,
          color: InkColors.textPrimary,
        ),
        displayMedium: GoogleFonts.notoSerif(
          fontSize: 45,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
          color: InkColors.textPrimary,
        ),
        displaySmall: GoogleFonts.notoSerif(
          fontSize: 36,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
          color: InkColors.textPrimary,
        ),

        // Headline - 섹션 제목
        headlineLarge: GoogleFonts.notoSerif(
          fontSize: 32,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
          color: InkColors.textPrimary,
        ),
        headlineMedium: GoogleFonts.notoSerif(
          fontSize: 28,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
          color: InkColors.textPrimary,
        ),
        headlineSmall: GoogleFonts.notoSerif(
          fontSize: 24,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
          color: InkColors.textPrimary,
        ),

        // Title - 작은 제목
        titleLarge: GoogleFonts.notoSans(
          fontSize: 22,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
          color: InkColors.textPrimary,
        ),
        titleMedium: GoogleFonts.notoSans(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.15,
          color: InkColors.textPrimary,
        ),
        titleSmall: GoogleFonts.notoSans(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.1,
          color: InkColors.textPrimary,
        ),

        // Body - 본문
        bodyLarge: GoogleFonts.notoSans(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          letterSpacing: 0.5,
          color: InkColors.textPrimary,
        ),
        bodyMedium: GoogleFonts.notoSans(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          letterSpacing: 0.25,
          color: InkColors.textSecondary,
        ),
        bodySmall: GoogleFonts.notoSans(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          letterSpacing: 0.4,
          color: InkColors.textSecondary,
        ),

        // Label - 버튼, 라벨
        labelLarge: GoogleFonts.notoSans(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.1,
          color: InkColors.textPrimary,
        ),
        labelMedium: GoogleFonts.notoSans(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
          color: InkColors.textPrimary,
        ),
        labelSmall: GoogleFonts.notoSans(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
          color: InkColors.textSecondary,
        ),
      ),

      // Card Theme - 잉크 자국 느낌
      cardTheme: CardThemeData(
        elevation: 0,
        color: InkColors.surface,
        shadowColor: InkColors.shadow.withOpacity(0.4),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),

      // Button Themes
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: InkColors.accent,
          foregroundColor: InkColors.textPrimary,
          disabledBackgroundColor: InkColors.surface,
          disabledForegroundColor: InkColors.textDisabled,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: GoogleFonts.notoSans(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: InkColors.secondary,
          disabledForegroundColor: InkColors.textDisabled,
          side: BorderSide(color: InkColors.secondary, width: 1.5),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: GoogleFonts.notoSans(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: InkColors.secondary,
          disabledForegroundColor: InkColors.textDisabled,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          textStyle: GoogleFonts.notoSans(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.5,
          ),
        ),
      ),

      // Navigation
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: InkColors.surface,
        indicatorColor: InkColors.secondary.withOpacity(0.24),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return GoogleFonts.notoSans(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: InkColors.secondary,
            );
          }
          return GoogleFonts.notoSans(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: InkColors.textSecondary,
          );
        }),
      ),

      // AppBar
      appBarTheme: AppBarTheme(
        backgroundColor: InkColors.deepBackground,
        foregroundColor: InkColors.textPrimary,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.notoSerif(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: InkColors.textPrimary,
        ),
      ),

      // Dialog
      dialogTheme: DialogThemeData(
        backgroundColor: InkColors.surface,
        elevation: 8,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        titleTextStyle: GoogleFonts.notoSerif(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: InkColors.textPrimary,
        ),
        contentTextStyle: GoogleFonts.notoSans(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: InkColors.textSecondary,
        ),
      ),

      // Input Decoration
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: InkColors.surface,
        contentPadding: const EdgeInsets.all(16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: InkColors.textHint, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: InkColors.secondary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: InkColors.error, width: 1),
        ),
        hintStyle: GoogleFonts.notoSans(
          fontSize: 14,
          color: InkColors.textHint,
        ),
        labelStyle: GoogleFonts.notoSans(
          fontSize: 14,
          color: InkColors.textSecondary,
        ),
      ),

      // Divider
      dividerTheme: DividerThemeData(
        color: InkColors.textHint.withOpacity(0.2),
        thickness: 1,
        space: 1,
      ),
    );
  }
}
