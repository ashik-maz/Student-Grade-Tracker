import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Custom theme extension for grade-specific colors and custom UI colors
/// to avoid hardcoding colors in widgets.
class GradeThemeExtension extends ThemeExtension<GradeThemeExtension> {
  final Color? gradeA;
  final Color? gradeB;
  final Color? gradeC;
  final Color? gradeF;
  final Color? cardBackground;
  final Color? statsCardBackground;
  final Color? progressTrack;
  final Color? progressIndicator;
  final Color? shadowColor;
  final Color? formBorderColor;

  const GradeThemeExtension({
    required this.gradeA,
    required this.gradeB,
    required this.gradeC,
    required this.gradeF,
    required this.cardBackground,
    required this.statsCardBackground,
    required this.progressTrack,
    required this.progressIndicator,
    required this.shadowColor,
    required this.formBorderColor,
  });

  @override
  GradeThemeExtension copyWith({
    Color? gradeA,
    Color? gradeB,
    Color? gradeC,
    Color? gradeF,
    Color? cardBackground,
    Color? statsCardBackground,
    Color? progressTrack,
    Color? progressIndicator,
    Color? shadowColor,
    Color? formBorderColor,
  }) {
    return GradeThemeExtension(
      gradeA: gradeA ?? this.gradeA,
      gradeB: gradeB ?? this.gradeB,
      gradeC: gradeC ?? this.gradeC,
      gradeF: gradeF ?? this.gradeF,
      cardBackground: cardBackground ?? this.cardBackground,
      statsCardBackground: statsCardBackground ?? this.statsCardBackground,
      progressTrack: progressTrack ?? this.progressTrack,
      progressIndicator: progressIndicator ?? this.progressIndicator,
      shadowColor: shadowColor ?? this.shadowColor,
      formBorderColor: formBorderColor ?? this.formBorderColor,
    );
  }

  @override
  GradeThemeExtension lerp(
    ThemeExtension<GradeThemeExtension>? other,
    double t,
  ) {
    if (other is! GradeThemeExtension) return this;
    return GradeThemeExtension(
      gradeA: Color.lerp(gradeA, other.gradeA, t),
      gradeB: Color.lerp(gradeB, other.gradeB, t),
      gradeC: Color.lerp(gradeC, other.gradeC, t),
      gradeF: Color.lerp(gradeF, other.gradeF, t),
      cardBackground: Color.lerp(cardBackground, other.cardBackground, t),
      statsCardBackground: Color.lerp(
        statsCardBackground,
        other.statsCardBackground,
        t,
      ),
      progressTrack: Color.lerp(progressTrack, other.progressTrack, t),
      progressIndicator: Color.lerp(
        progressIndicator,
        other.progressIndicator,
        t,
      ),
      shadowColor: Color.lerp(shadowColor, other.shadowColor, t),
      formBorderColor: Color.lerp(formBorderColor, other.formBorderColor, t),
    );
  }
}

class AppTheme {
  // Brand colors
  static const Color _primaryDark = Color(0xFF8B5CF6); // Electric Violet
  static const Color _secondaryDark = Color(0xFF06B6D4); // Cyan Accent
  static const Color _scaffoldBgDark = Color(0xFF0B0B0E); // Deep Obsidian

  static const Color _primaryLight = Color(0xFF6366F1); // Indigo
  static const Color _secondaryLight = Color(0xFF0EA5E9); // Teal-Blue
  static const Color _scaffoldBgLight = Color(0xFFF3F4F6); // Soft Cool Gray

  /// Dark Theme Definition
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: _scaffoldBgDark,
      cardColor: const Color(0xFF13131A),
      primaryColor: _primaryDark,
      colorScheme: const ColorScheme.dark(
        primary: _primaryDark,
        secondary: _secondaryDark,
        surface: Color(0xFF13131A),
        error: Color(0xFFEF4444),
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: Color(0xFFE5E7EB),
        onError: Colors.white,
      ),
      textTheme: GoogleFonts.outfitTextTheme(ThemeData.dark().textTheme)
          .copyWith(
            titleLarge: GoogleFonts.outfit(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
            titleMedium: GoogleFonts.outfit(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: const Color(0xFFE5E7EB),
            ),
            bodyLarge: GoogleFonts.outfit(
              fontSize: 16,
              fontWeight: FontWeight.normal,
              color: const Color(0xFFD1D5DB),
            ),
            bodyMedium: GoogleFonts.outfit(
              fontSize: 14,
              fontWeight: FontWeight.normal,
              color: const Color(0xFF9CA3AF),
            ),
          ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.white),
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Color(0xFF0D0D11),
        selectedItemColor: _primaryDark,
        unselectedItemColor: Color(0xFF6B7280),
        elevation: 10,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
        unselectedLabelStyle: TextStyle(
          fontWeight: FontWeight.normal,
          fontSize: 12,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFF161622),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 18,
        ),
        labelStyle: const TextStyle(color: Color(0xFF9CA3AF)),
        floatingLabelStyle: const TextStyle(color: _primaryDark),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFF242435), width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: _primaryDark, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFEF4444), width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFEF4444), width: 2),
        ),
      ),
      cardTheme: CardThemeData(
        color: const Color(0xFF13131A),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: Color(0xFF1E1E26), width: 1),
        ),
      ),
      extensions: <ThemeExtension<dynamic>>[
        const GradeThemeExtension(
          gradeA: Color(0xFF10B981), // Green
          gradeB: Color(0xFF3B82F6), // Blue
          gradeC: Color(0xFFF59E0B), // Orange/Amber
          gradeF: Color(0xFFEF4444), // Red
          cardBackground: Color(0xFF13131A),
          statsCardBackground: Color(0xFF161622),
          progressTrack: Color(0xFF1F1F2E),
          progressIndicator: _primaryDark,
          shadowColor: Colors.black45,
          formBorderColor: Color(0xFF242435),
        ),
      ],
    );
  }

  /// Light Theme Definition
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: _scaffoldBgLight,
      cardColor: Colors.white,
      primaryColor: _primaryLight,
      colorScheme: const ColorScheme.light(
        primary: _primaryLight,
        secondary: _secondaryLight,
        surface: Colors.white,
        error: Color(0xFFDC2626),
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: Color(0xFF1F2937),
        onError: Colors.white,
      ),
      textTheme: GoogleFonts.outfitTextTheme(ThemeData.light().textTheme)
          .copyWith(
            titleLarge: GoogleFonts.outfit(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF111827),
            ),
            titleMedium: GoogleFonts.outfit(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF374151),
            ),
            bodyLarge: GoogleFonts.outfit(
              fontSize: 16,
              fontWeight: FontWeight.normal,
              color: const Color(0xFF4B5563),
            ),
            bodyMedium: GoogleFonts.outfit(
              fontSize: 14,
              fontWeight: FontWeight.normal,
              color: const Color(0xFF6B7280),
            ),
          ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: Color(0xFF111827)),
        titleTextStyle: TextStyle(
          color: Color(0xFF111827),
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.white,
        selectedItemColor: _primaryLight,
        unselectedItemColor: Color(0xFF9CA3AF),
        elevation: 10,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
        unselectedLabelStyle: TextStyle(
          fontWeight: FontWeight.normal,
          fontSize: 12,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFFF9FAFB),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 18,
        ),
        labelStyle: const TextStyle(color: Color(0xFF6B7280)),
        floatingLabelStyle: const TextStyle(color: _primaryLight),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFE5E7EB), width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: _primaryLight, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFDC2626), width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFDC2626), width: 2),
        ),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 4,
        shadowColor: const Color(0x1F000000),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: Color(0xFFF3F4F6), width: 1),
        ),
      ),
      extensions: <ThemeExtension<dynamic>>[
        const GradeThemeExtension(
          gradeA: Color(0xFF059669), // Darker Green for light bg
          gradeB: Color(0xFF2563EB), // Darker Blue
          gradeC: Color(0xFFD97706), // Darker Orange
          gradeF: Color(0xFFDC2626), // Darker Red
          cardBackground: Colors.white,
          statsCardBackground: Color(0xFFF9FAFB),
          progressTrack: Color(0xFFE5E7EB),
          progressIndicator: _primaryLight,
          shadowColor: Color(0x0F000000),
          formBorderColor: Color(0xFFE5E7EB),
        ),
      ],
    );
  }
}

extension ColorOpacityCompatible on Color {
  /// A backward-compatible, warning-free version of withOpacity using [withAlpha].
  Color withOpacityCompatible(double opacity) {
    assert(opacity >= 0.0 && opacity <= 1.0);
    return withAlpha((opacity * 255).round());
  }
}
