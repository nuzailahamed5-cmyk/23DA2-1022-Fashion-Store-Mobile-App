import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DesignTokens {
  static const double margin = 20.0;
  static const double xl = 32.0;
  static const double lg = 24.0;
  static const double md = 16.0;
  static const double sm = 12.0;
  static const double xs = 8.0;
  static const double base = 4.0;
  static const double gutter = 12.0;

  static const double radiusXL = 24.0;
  static const double radius32 = 32.0;
  static const double radiusLG = 16.0;
}

class AppTheme {
  // Colors from HTML/Tailwind Config
  static const Color primary = Color(0xFFa04100);
  static const Color primaryContainer = Color(0xFFff6b00);
  static const Color onPrimary = Color(0xFFffffff);
  static const Color secondary = Color(0xFF5f5e5e);
  static const Color onSecondary = Color(0xFFffffff);
  static const Color surface = Color(0xFFfcf9f8);
  static const Color onSurface = Color(0xFF1c1b1b);
  static const Color background = Color(0xFFfcf9f8);
  static const Color onBackground = Color(0xFF1c1b1b);
  static const Color surfaceContainerHighest = Color(0xFFe5e2e1);
  static const Color surfaceContainerLow = Color(0xFFf6f3f2);
  static const Color surfaceContainerLowest = Color(0xFFffffff);
  static const Color outline = Color(0xFF8e7164);
  static const Color outlineVariant = Color(0xFFe2bfb0);
  static const Color error = Color(0xFFba1a1a);
  static const Color zinc950 = Color(0xFF09090b);

  static const String dummyImage = 'https://lh3.googleusercontent.com/aida-public/AB6AXuBneDg22EwKcPOFteq691A24snpkJ7PftkMq9k39qjkIlDqV2wK5fTvywp5Jabx97UrCK7mTQ-t_xDtNlFsD4UEwWnhRqDYBUpctUdElcGelNxgvUCuMzPRh4BHoSAhMrXB5BFSNcBujakzzIrlXbwQOkTB8ya_g5qNA1wgtUh6Du0JAuJMUVY1DVSBXwm3ytRHYPo5CxAbqdkLv7reaqDvS_GXXWTskpYcQPtWOHW97jSqGbrP3jQTfzcpgbP21ZhLuFHChTLHXewo';
  static const String productImage1 = 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&q=80&w=800';
  static const String productImage2 = 'https://images.unsplash.com/photo-1551107696-a4b0c5a0d9a2?auto=format&fit=crop&q=80&w=800';
  static const String productImage3 = 'https://images.unsplash.com/photo-1600185365483-26d7a4cc7519?auto=format&fit=crop&q=80&w=800';
  static const String dressImage1 = 'https://images.unsplash.com/photo-1595777457583-95e059d581b8?auto=format&fit=crop&q=80&w=800';
  static const String hoodieImage1 = 'https://images.unsplash.com/photo-1556821840-3a63f95609a7?auto=format&fit=crop&q=80&w=800';
  static const String profileImage = 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&q=80&w=400';

  static ThemeData get lightTheme {
    final baseTextTheme = GoogleFonts.epilogueTextTheme();
    
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        primary: primary,
        onPrimary: onPrimary,
        primaryContainer: primaryContainer,
        secondary: secondary,
        onSecondary: onSecondary,
        surface: surface,
        onSurface: onSurface,
        error: error,
      ),
      scaffoldBackgroundColor: background,
      fontFamily: GoogleFonts.epilogue().fontFamily,
      textTheme: baseTextTheme.copyWith(
        displayLarge: baseTextTheme.displayLarge?.copyWith(
          fontSize: 32,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.64, // -0.02em
          color: onSurface,
        ),
        displayMedium: baseTextTheme.displayMedium?.copyWith(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.24, // -0.01em
          color: onSurface,
        ),
        displaySmall: baseTextTheme.displaySmall?.copyWith(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: onSurface,
        ),
        bodyLarge: baseTextTheme.bodyLarge?.copyWith(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: onSurface,
        ),
        bodyMedium: baseTextTheme.bodyMedium?.copyWith(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: onSurface,
        ),
        labelLarge: baseTextTheme.labelLarge?.copyWith(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: onSurface,
        ),
        labelSmall: baseTextTheme.labelSmall?.copyWith(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: onSurface,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        iconTheme: const IconThemeData(color: onSurface),
        titleTextStyle: GoogleFonts.epilogue(
          fontSize: 24,
          fontWeight: FontWeight.w900,
          fontStyle: FontStyle.italic,
          letterSpacing: -1.0,
          color: onSurface,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryContainer,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          shape: const StadiumBorder(),
          textStyle: GoogleFonts.epilogue(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.2,
          ),
        ),
      ),
      cardTheme: CardThemeData(
        color: surfaceContainerLowest,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DesignTokens.radiusXL),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceContainerLow,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DesignTokens.radiusXL),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DesignTokens.radiusXL),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DesignTokens.radiusXL),
          borderSide: const BorderSide(color: primaryContainer, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      ),
    );
  }
}
