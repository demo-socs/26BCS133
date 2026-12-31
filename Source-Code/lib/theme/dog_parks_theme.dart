import 'package:material_ui/material_ui.dart';

/// Consistent spacing scale for DogParksNear layouts.
abstract final class DogParksSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
}

/// Consistent corner radius tokens for DogParksNear components.
abstract final class DogParksRadius {
  static const double sm = 10;
  static const double md = 16;
  static const double lg = 20;
  static const double pill = 999;
}

/// Natural green, white, and earthy Material 3 theme for DogParksNear.
abstract final class DogParksTheme {
  static const Color primaryGreen = Color(0xFF2E6F40);
  static const Color secondarySage = Color(0xFF6B8E6E);
  static const Color accentBark = Color(0xFF8C6D46);
  static const Color lightBackground = Color(0xFFF7FAF6);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color darkBackground = Color(0xFF101812);
  static const Color darkSurface = Color(0xFF18241B);

  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(
      seedColor: primaryGreen,
      primary: primaryGreen,
      secondary: secondarySage,
      tertiary: accentBark,
      surface: lightSurface,
      brightness: Brightness.light,
    );

    return _buildTheme(scheme, lightBackground, lightSurface);
  }

  static ThemeData get dark {
    final scheme = ColorScheme.fromSeed(
      seedColor: primaryGreen,
      secondary: secondarySage,
      tertiary: accentBark,
      surface: darkSurface,
      brightness: Brightness.dark,
    );

    return _buildTheme(scheme, darkBackground, darkSurface);
  }

  static ThemeData _buildTheme(
    ColorScheme scheme,
    Color scaffoldBg,
    Color cardBg,
  ) {
    final shapeMd = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(DogParksRadius.md),
    );
    final shapeLg = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(DogParksRadius.lg),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: scaffoldBg,
      textTheme: _textTheme(scheme.onSurface),
      iconTheme: IconThemeData(color: scheme.primary, size: 24),
      appBarTheme: AppBarTheme(
        backgroundColor: scaffoldBg,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: cardBg,
        elevation: 0,
        margin: const EdgeInsets.symmetric(
          horizontal: DogParksSpacing.md,
          vertical: DogParksSpacing.sm,
        ),
        shape: shapeLg,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: scheme.primaryContainer.withValues(alpha: 0.45),
        labelStyle: TextStyle(
          color: scheme.onPrimaryContainer,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DogParksRadius.pill),
        ),
        side: BorderSide.none,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          padding: const EdgeInsets.symmetric(
            horizontal: DogParksSpacing.lg,
            vertical: DogParksSpacing.md,
          ),
          shape: shapeMd,
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: scheme.primary,
          side: BorderSide(color: scheme.primary),
          padding: const EdgeInsets.symmetric(
            horizontal: DogParksSpacing.lg,
            vertical: DogParksSpacing.md,
          ),
          shape: shapeMd,
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: scheme.primary,
          shape: shapeMd,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: cardBg,
        indicatorColor: scheme.primaryContainer,
        elevation: 0,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cardBg,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: DogParksSpacing.md,
          vertical: DogParksSpacing.sm + 4,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DogParksRadius.md),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DogParksRadius.md),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DogParksRadius.md),
          borderSide: BorderSide(color: scheme.primary, width: 1.5),
        ),
      ),
    );
  }

  static TextTheme _textTheme(Color baseColor) {
    return TextTheme(
      headlineSmall: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: baseColor,
        letterSpacing: -0.3,
      ),
      titleLarge: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: baseColor,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: baseColor,
      ),
      bodyLarge: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        color: baseColor,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: baseColor.withValues(alpha: 0.85),
      ),
      bodySmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: baseColor.withValues(alpha: 0.7),
      ),
      labelLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: baseColor,
      ),
    );
  }
}
