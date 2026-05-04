import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_colors.dart';
import 'app_typography.dart';

class AppTheme {
  const AppTheme._();

  static const double _radiusBase = 4;
  static const double _hairlineWidth = 1;

  static ThemeData light() => _build(brightness: Brightness.light);
  static ThemeData dark() => _build(brightness: Brightness.dark);

  static ThemeData _build({required Brightness brightness}) {
    final dark = brightness == Brightness.dark;

    final paper = dark ? AppColors.paperDark : AppColors.paper;
    final paperElevated = dark
        ? AppColors.paperDarkElevated
        : AppColors.paperElevated;
    final ink = dark ? AppColors.inkOnDark : AppColors.ink;
    final inkSoft = dark ? AppColors.inkSoftOnDark : AppColors.inkSoft;
    final muted = dark ? AppColors.inkMutedOnDark : AppColors.inkMuted;
    final hairline = dark ? AppColors.hairlineDark : AppColors.hairline;
    final accent = dark ? AppColors.accentDark : AppColors.accent;
    final danger = dark ? AppColors.dangerDark : AppColors.danger;

    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: accent,
      onPrimary: dark ? AppColors.paperDark : AppColors.paper,
      secondary: ink,
      onSecondary: paper,
      error: danger,
      onError: dark ? AppColors.paperDark : AppColors.paper,
      surface: paper,
      onSurface: ink,
      surfaceContainerHighest: paperElevated,
      onSurfaceVariant: inkSoft,
      outline: hairline,
      outlineVariant: hairline,
    );

    final textTheme = AppTypography.themeFor(dark: dark);

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: paper,
      canvasColor: paper,
      dividerColor: hairline,
      hintColor: muted,
      textTheme: textTheme,
      primaryTextTheme: textTheme,

      appBarTheme: AppBarTheme(
        backgroundColor: paper,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        iconTheme: IconThemeData(color: ink),
        titleTextStyle: textTheme.titleLarge,
        systemOverlayStyle: dark
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark,
      ),

      dividerTheme: DividerThemeData(
        color: hairline,
        thickness: _hairlineWidth,
        space: _hairlineWidth,
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: dark ? AppColors.paperDarkElevated : paper,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 16,
        ),
        labelStyle: textTheme.bodyMedium?.copyWith(color: muted),
        hintStyle: textTheme.bodyMedium?.copyWith(color: muted),
        helperStyle: textTheme.bodySmall,
        errorStyle: textTheme.bodySmall?.copyWith(color: danger),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(_radiusBase),
          borderSide: BorderSide(color: hairline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(_radiusBase),
          borderSide: BorderSide(color: hairline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(_radiusBase),
          borderSide: BorderSide(color: ink, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(_radiusBase),
          borderSide: BorderSide(color: danger),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(_radiusBase),
          borderSide: BorderSide(color: danger, width: 1.5),
        ),
      ),

      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: ink,
          foregroundColor: paper,
          disabledBackgroundColor: hairline,
          disabledForegroundColor: muted,
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(_radiusBase),
          ),
          textStyle: textTheme.labelLarge?.copyWith(color: paper),
          padding: const EdgeInsets.symmetric(horizontal: 20),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: ink,
          minimumSize: const Size.fromHeight(52),
          side: BorderSide(color: hairline),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(_radiusBase),
          ),
          textStyle: textTheme.labelLarge,
          padding: const EdgeInsets.symmetric(horizontal: 20),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: ink,
          textStyle: textTheme.labelLarge,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(_radiusBase),
          ),
        ),
      ),

      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: paper,
        indicatorColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        height: 64,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return textTheme.labelMedium?.copyWith(
            color: selected ? ink : muted,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(color: selected ? ink : muted, size: 22);
        }),
      ),

      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: paper,
        indicatorColor: Colors.transparent,
        selectedIconTheme: IconThemeData(color: ink, size: 22),
        unselectedIconTheme: IconThemeData(color: muted, size: 22),
        selectedLabelTextStyle: textTheme.labelMedium?.copyWith(color: ink),
        unselectedLabelTextStyle: textTheme.labelMedium?.copyWith(color: muted),
      ),

      dialogTheme: DialogThemeData(
        backgroundColor: paper,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: hairline),
          borderRadius: BorderRadius.circular(_radiusBase),
        ),
        titleTextStyle: textTheme.headlineMedium,
        contentTextStyle: textTheme.bodyMedium,
      ),

      snackBarTheme: SnackBarThemeData(
        backgroundColor: ink,
        contentTextStyle: textTheme.bodyMedium?.copyWith(color: paper),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_radiusBase),
        ),
      ),

      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: accent,
        linearTrackColor: hairline,
        circularTrackColor: hairline,
      ),

      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
    );
  }
}
