import 'package:material_ui/material_ui.dart';

/// Design tokens. Light values were measured from the approved screens
/// (docs/design/design-system.md). **Dark values are Proposed and not approved by the
/// Product Owner** (task B0-T07 condition); the design set has no Dark screens.
abstract final class AppColors {
  // Light (observed)
  static const lightPrimary = Color(0xFF127043);
  static const lightPrimaryStrong = Color(0xFF175E37);
  static const lightSurface = Color(0xFFFDFDFC);
  static const lightSurfaceTint = Color(0xFFE9F2EB);
  static const lightAccent = Color(0xFFE1F8A2);
  static const lightWarning = Color(0xFFF7C55D);

  // Dark (Proposed)
  static const darkPrimary = Color(0xFF3FB77A);
  static const darkPrimaryStrong = Color(0xFF1F7A4A);
  static const darkSurface = Color(0xFF0F1A14);
  static const darkSurfaceTint = Color(0xFF1A2A21);
  static const darkAccent = Color(0xFFC7E86B);
  static const darkWarning = Color(0xFFF2B84A);
}

abstract final class AppTheme {
  static ThemeData get light => _build(
    ColorScheme.fromSeed(
      seedColor: AppColors.lightPrimary,
      brightness: Brightness.light,
    ).copyWith(
      primary: AppColors.lightPrimary,
      onPrimary: Colors.white,
      primaryContainer: AppColors.lightPrimaryStrong,
      onPrimaryContainer: Colors.white,
      secondaryContainer: AppColors.lightAccent,
      onSecondaryContainer: const Color(0xFF1B2A12),
      surface: AppColors.lightSurface,
      surfaceContainerHighest: AppColors.lightSurfaceTint,
      tertiary: AppColors.lightWarning,
    ),
  );

  static ThemeData get dark => _build(
    ColorScheme.fromSeed(
      seedColor: AppColors.darkPrimary,
      brightness: Brightness.dark,
    ).copyWith(
      primary: AppColors.darkPrimary,
      onPrimary: const Color(0xFF00210F),
      primaryContainer: AppColors.darkPrimaryStrong,
      onPrimaryContainer: Colors.white,
      secondaryContainer: AppColors.darkAccent,
      onSecondaryContainer: const Color(0xFF1B2A12),
      surface: AppColors.darkSurface,
      surfaceContainerHighest: AppColors.darkSurfaceTint,
      tertiary: AppColors.darkWarning,
    ),
  );

  static ThemeData _build(ColorScheme scheme) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
    );
  }
}
