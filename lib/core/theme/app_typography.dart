import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

class AppTypography {
  const AppTypography._();

  static TextTheme themeFor({required bool dark}) {
    final ink = dark ? AppColors.inkOnDark : AppColors.ink;
    final inkSoft = dark ? AppColors.inkSoftOnDark : AppColors.inkSoft;
    final muted = dark ? AppColors.inkMutedOnDark : AppColors.inkMuted;

    final serif = GoogleFonts.ibmPlexSerifTextTheme();
    final sans = GoogleFonts.interTextTheme();
    final mono = GoogleFonts.jetBrainsMono();

    return TextTheme(
      displayLarge: serif.displayLarge?.copyWith(
        color: ink,
        fontSize: 44,
        height: 1.05,
        letterSpacing: -0.5,
        fontWeight: FontWeight.w500,
      ),
      displayMedium: serif.displayMedium?.copyWith(
        color: ink,
        fontSize: 34,
        height: 1.1,
        letterSpacing: -0.4,
        fontWeight: FontWeight.w500,
      ),
      displaySmall: serif.displaySmall?.copyWith(
        color: ink,
        fontSize: 26,
        height: 1.15,
        letterSpacing: -0.2,
        fontWeight: FontWeight.w500,
      ),
      headlineMedium: serif.headlineMedium?.copyWith(
        color: ink,
        fontSize: 22,
        height: 1.2,
        fontWeight: FontWeight.w500,
      ),
      titleLarge: sans.titleLarge?.copyWith(
        color: ink,
        fontSize: 17,
        height: 1.3,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.1,
      ),
      titleMedium: sans.titleMedium?.copyWith(
        color: ink,
        fontSize: 15,
        height: 1.35,
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: sans.bodyLarge?.copyWith(
        color: ink,
        fontSize: 15,
        height: 1.5,
      ),
      bodyMedium: sans.bodyMedium?.copyWith(
        color: inkSoft,
        fontSize: 14,
        height: 1.45,
      ),
      bodySmall: sans.bodySmall?.copyWith(
        color: muted,
        fontSize: 12,
        height: 1.4,
      ),
      labelLarge: sans.labelLarge?.copyWith(
        color: ink,
        fontSize: 13,
        letterSpacing: 0.4,
        fontWeight: FontWeight.w600,
      ),
      labelMedium: sans.labelMedium?.copyWith(
        color: muted,
        fontSize: 11,
        letterSpacing: 0.8,
        fontWeight: FontWeight.w600,
      ),
      labelSmall: mono.copyWith(
        color: muted,
        fontSize: 11,
        height: 1.3,
        letterSpacing: 0.4,
      ),
    );
  }

  static TextStyle mono({
    required bool dark,
    double size = 13,
    FontWeight weight = FontWeight.w500,
  }) => GoogleFonts.jetBrainsMono(
    color: dark ? AppColors.inkOnDark : AppColors.ink,
    fontSize: size,
    fontWeight: weight,
    height: 1.2,
    letterSpacing: 0,
  );
}
