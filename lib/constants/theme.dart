import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Light theme colors - Modern professional palette
  static const primary = Color(0xFF6366F1);           // Modern indigo
  static const primaryVariant = Color(0xFF8B5CF6);     // Lighter purple
  static const secondary = Color(0xFF10B981);          // Emerald accent
  static const secondaryVariant = Color(0xFF059669);   // Darker emerald
  static const accent = Color(0xFFF59E0B);             // Amber accent
  static const background = Color(0xFFFCFCFD);         // Pure white background
  static const surface = Colors.white;
  static const cardBackground = Color(0xFFFFFFFF);     // Pure white cards
  static const error = Color(0xFFEF4444);              // Modern red
  static const success = Color(0xFF10B981);            // Emerald success
  static const warning = Color(0xFFF59E0B);            // Amber warning
  static const info = Color(0xFF3B82F6);               // Blue info
  static const onPrimary = Colors.white;
  static const onSecondary = Colors.white;
  static const onBackground = Color(0xFF111827);       // Rich dark gray
  static const onSurface = Color(0xFF111827);          // Rich dark gray
  static const onError = Colors.white;
  static const textPrimary = Color(0xFF111827);        // Rich dark text
  static const textSecondary = Color(0xFF6B7280);      // Professional gray
  static const textTertiary = Color(0xFF9CA3AF);       // Light professional gray
  static const divider = Color(0xFFF3F4F6);            // Subtle divider
  static const disabled = Color(0xFFD1D5DB);           // Disabled state
  
  // Dark theme colors - Professional dark palette
  static const primaryDark = Color(0xFF818CF8);       // Lighter indigo
  static const primaryVariantDark = Color(0xFFA78BFA); // Lighter purple
  static const secondaryDark = Color(0xFF34D399);     // Light emerald
  static const secondaryVariantDark = Color(0xFF10B981); // Emerald
  static const accentDark = Color(0xFFFBBF24);        // Light amber
  static const backgroundDark = Color(0xFF0F172A);    // Slate dark
  static const surfaceDark = Color(0xFF1E293B);       // Slate surface
  static const cardBackgroundDark = Color(0xFF334155); // Slate card
  static const errorDark = Color(0xFFF87171);         // Light red
  static const successDark = Color(0xFF34D399);       // Light emerald
  static const warningDark = Color(0xFFFBBF24);       // Light amber
  static const infoDark = Color(0xFF60A5FA);          // Light blue
  static const onPrimaryDark = Colors.white;
  static const onSecondaryDark = Colors.white;
  static const onBackgroundDark = Color(0xFFF1F5F9);  // Slate light
  static const onSurfaceDark = Color(0xFFF1F5F9);     // Slate light
  static const onErrorDark = Colors.white;
  static const textPrimaryDark = Color(0xFFF1F5F9);    // Slate light text
  static const textSecondaryDark = Color(0xFF94A3B8);  // Slate medium
  static const textTertiaryDark = Color(0xFF64748B);   // Slate darker
  static const dividerDark = Color(0xFF475569);        // Slate divider
  static const disabledDark = Color(0xFF64748B);       // Slate disabled
}

class AppTheme {
  // Typography - Using Google Fonts Inter for professional look
  
  static TextTheme get _baseTextTheme => GoogleFonts.interTextTheme(
    TextTheme(
      displayLarge: TextStyle(fontWeight: FontWeight.w700, fontSize: 32, letterSpacing: -0.5, height: 1.2),
      displayMedium: TextStyle(fontWeight: FontWeight.w600, fontSize: 28, letterSpacing: -0.5, height: 1.2),
      displaySmall: TextStyle(fontWeight: FontWeight.w600, fontSize: 24, letterSpacing: -0.25, height: 1.3),
      headlineLarge: TextStyle(fontWeight: FontWeight.w600, fontSize: 22, letterSpacing: -0.25, height: 1.3),
      headlineMedium: TextStyle(fontWeight: FontWeight.w600, fontSize: 20, letterSpacing: 0, height: 1.4),
      headlineSmall: TextStyle(fontWeight: FontWeight.w600, fontSize: 18, letterSpacing: 0, height: 1.4),
      titleLarge: TextStyle(fontWeight: FontWeight.w600, fontSize: 16, letterSpacing: 0, height: 1.5),
      titleMedium: TextStyle(fontWeight: FontWeight.w500, fontSize: 14, letterSpacing: 0.1, height: 1.4),
      titleSmall: TextStyle(fontWeight: FontWeight.w500, fontSize: 13, letterSpacing: 0.1, height: 1.4),
      bodyLarge: TextStyle(fontWeight: FontWeight.w400, fontSize: 16, letterSpacing: 0, height: 1.5),
      bodyMedium: TextStyle(fontWeight: FontWeight.w400, fontSize: 14, letterSpacing: 0, height: 1.4),
      bodySmall: TextStyle(fontWeight: FontWeight.w400, fontSize: 12, letterSpacing: 0, height: 1.4),
      labelLarge: TextStyle(fontWeight: FontWeight.w500, fontSize: 14, letterSpacing: 0.1, height: 1.4),
      labelMedium: TextStyle(fontWeight: FontWeight.w500, fontSize: 12, letterSpacing: 0.1, height: 1.3),
      labelSmall: TextStyle(fontWeight: FontWeight.w500, fontSize: 11, letterSpacing: 0.5, height: 1.3),
    ),
  );
  
  // Light theme
  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: AppColors.primary,
    colorScheme: ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.primary,
      onPrimary: AppColors.onPrimary,
      primaryContainer: AppColors.primaryVariant,
      onPrimaryContainer: AppColors.onPrimary,
      secondary: AppColors.secondary,
      onSecondary: AppColors.onSecondary,
      secondaryContainer: AppColors.secondaryVariant,
      onSecondaryContainer: AppColors.onSecondary,
      tertiary: AppColors.accent,
      onTertiary: Colors.white,
      tertiaryContainer: AppColors.accent,
      onTertiaryContainer: Colors.white,
      error: AppColors.error,
      onError: AppColors.onError,
      errorContainer: AppColors.error.withOpacity(0.1),
      onErrorContainer: AppColors.error,
      background: AppColors.background,
      onBackground: AppColors.onBackground,
      surface: AppColors.surface,
      onSurface: AppColors.onSurface,
      surfaceVariant: AppColors.background,
      onSurfaceVariant: AppColors.textSecondary,
      outline: AppColors.divider,
      outlineVariant: AppColors.divider.withOpacity(0.5),
      shadow: Colors.black.withOpacity(0.1),
      scrim: Colors.black.withOpacity(0.3),
      inverseSurface: AppColors.textPrimary,
      onInverseSurface: AppColors.surface,
      inversePrimary: AppColors.primaryVariant,
      surfaceTint: Colors.transparent,
    ),
    textTheme: _baseTextTheme,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.surface,
      foregroundColor: AppColors.textPrimary,
      elevation: 0,
      scrolledUnderElevation: 1,
      centerTitle: false,
      titleTextStyle: GoogleFonts.inter(
        fontWeight: FontWeight.w600,
        fontSize: 20,
        color: AppColors.textPrimary,
      ),
      shadowColor: Colors.black.withOpacity(0.05),
    ),
    scaffoldBackgroundColor: AppColors.background,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: AppColors.onPrimary,
        backgroundColor: AppColors.primary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        minimumSize: const Size(120, 48),
        elevation: 0,
        shadowColor: Colors.transparent,
        textStyle: GoogleFonts.inter(
          fontWeight: FontWeight.w600,
          fontSize: 16,
        ),
      ),
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: AppColors.divider, width: 1),
      ),
      color: AppColors.cardBackground,
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.black.withOpacity(0.04),
      margin: EdgeInsets.zero,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: AppColors.divider, width: 1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: AppColors.divider, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.primary, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.error, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.error, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      isDense: true,
      labelStyle: TextStyle(color: AppColors.textSecondary),
      hintStyle: TextStyle(color: AppColors.textTertiary),
      errorStyle: TextStyle(color: AppColors.error, fontWeight: FontWeight.w500),
      prefixIconColor: AppColors.textSecondary,
      suffixIconColor: AppColors.textSecondary,
    ),
    dividerTheme: DividerThemeData(
      color: AppColors.divider,
      thickness: 1,
      space: 1,
    ),
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.background,
      disabledColor: AppColors.disabled,
      selectedColor: AppColors.primary,
      secondarySelectedColor: AppColors.primary,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      labelStyle: TextStyle(color: AppColors.textPrimary),
      secondaryLabelStyle: TextStyle(color: AppColors.onPrimary),
      brightness: Brightness.light,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppColors.textPrimary,
      contentTextStyle: TextStyle(color: AppColors.surface),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      behavior: SnackBarBehavior.floating,
      elevation: 4,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.surface,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.textSecondary,
      elevation: 8,
      type: BottomNavigationBarType.fixed,
      selectedLabelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
      unselectedLabelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
    ),
    tabBarTheme: TabBarThemeData(
      labelColor: AppColors.primary,
      unselectedLabelColor: AppColors.textSecondary,
      indicatorColor: AppColors.primary,
      indicatorSize: TabBarIndicatorSize.label,
      labelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
      unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14)
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 8,
      titleTextStyle: GoogleFonts.inter(
        color: AppColors.textPrimary,
        fontWeight: FontWeight.w600,
        fontSize: 20,
      ),
      contentTextStyle: GoogleFonts.inter(
        color: AppColors.textSecondary,
        fontSize: 16,
      ),
    ),
  );
  
  // Dark theme
  static ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primaryColor: AppColors.primaryDark,
    colorScheme: ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.primaryDark,
      onPrimary: AppColors.onPrimaryDark,
      primaryContainer: AppColors.primaryVariantDark,
      onPrimaryContainer: AppColors.onPrimaryDark,
      secondary: AppColors.secondaryDark,
      onSecondary: AppColors.onSecondaryDark,
      secondaryContainer: AppColors.secondaryVariantDark,
      onSecondaryContainer: AppColors.onSecondaryDark,
      tertiary: AppColors.accentDark,
      onTertiary: Colors.white,
      tertiaryContainer: AppColors.accentDark,
      onTertiaryContainer: Colors.white,
      error: AppColors.errorDark,
      onError: AppColors.onErrorDark,
      errorContainer: AppColors.errorDark.withOpacity(0.1),
      onErrorContainer: AppColors.errorDark,
      background: AppColors.backgroundDark,
      onBackground: AppColors.onBackgroundDark,
      surface: AppColors.surfaceDark,
      onSurface: AppColors.onSurfaceDark,
      surfaceVariant: AppColors.backgroundDark,
      onSurfaceVariant: AppColors.textSecondaryDark,
      outline: AppColors.dividerDark,
      outlineVariant: AppColors.dividerDark.withOpacity(0.5),
      shadow: Colors.black.withOpacity(0.3),
      scrim: Colors.black.withOpacity(0.5),
      inverseSurface: AppColors.textPrimaryDark,
      onInverseSurface: AppColors.surfaceDark,
      inversePrimary: AppColors.primaryVariantDark,
      surfaceTint: Colors.transparent,
    ),
    textTheme: _baseTextTheme.apply(
      bodyColor: AppColors.textPrimaryDark,
      displayColor: AppColors.textPrimaryDark,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.surfaceDark,
      foregroundColor: AppColors.textPrimaryDark,
      elevation: 0,
      scrolledUnderElevation: 1,
      centerTitle: false,
      titleTextStyle: GoogleFonts.inter(
        fontWeight: FontWeight.w600,
        fontSize: 20,
        color: AppColors.textPrimaryDark,
      ),
      shadowColor: Colors.black.withOpacity(0.1),
    ),
    scaffoldBackgroundColor: AppColors.backgroundDark,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: AppColors.onPrimaryDark,
        backgroundColor: AppColors.primaryDark,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        minimumSize: const Size(120, 48),
        elevation: 0,
        shadowColor: Colors.transparent,
        textStyle: GoogleFonts.inter(
          fontWeight: FontWeight.w600,
          fontSize: 16,
        ),
      ),
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: AppColors.dividerDark, width: 1),
      ),
      color: AppColors.cardBackgroundDark,
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.black.withOpacity(0.2),
      margin: EdgeInsets.zero,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surfaceDark,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: AppColors.dividerDark, width: 1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: AppColors.dividerDark, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.primaryDark, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.errorDark, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.errorDark, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      isDense: true,
      labelStyle: TextStyle(color: AppColors.textSecondaryDark),
      hintStyle: TextStyle(color: AppColors.textTertiaryDark),
      errorStyle: TextStyle(color: AppColors.errorDark, fontWeight: FontWeight.w500),
      prefixIconColor: AppColors.textSecondaryDark,
      suffixIconColor: AppColors.textSecondaryDark,
    ),
    dividerTheme: DividerThemeData(
      color: AppColors.dividerDark,
      thickness: 1,
      space: 1,
    ),
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.backgroundDark,
      disabledColor: AppColors.disabledDark,
      selectedColor: AppColors.primaryDark,
      secondarySelectedColor: AppColors.primaryDark,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      labelStyle: TextStyle(color: AppColors.textPrimaryDark),
      secondaryLabelStyle: TextStyle(color: AppColors.onPrimaryDark),
      brightness: Brightness.dark,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppColors.textPrimaryDark,
      contentTextStyle: TextStyle(color: AppColors.surfaceDark),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      behavior: SnackBarBehavior.floating,
      elevation: 4,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.surfaceDark,
      selectedItemColor: AppColors.primaryDark,
      unselectedItemColor: AppColors.textSecondaryDark,
      elevation: 8,
      type: BottomNavigationBarType.fixed,
      selectedLabelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
      unselectedLabelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
    ),
    tabBarTheme: TabBarThemeData(
      labelColor: AppColors.primaryDark,
      unselectedLabelColor: AppColors.textSecondaryDark,
      indicatorColor: AppColors.primaryDark,
      indicatorSize: TabBarIndicatorSize.label,
      labelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
      unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14)
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: AppColors.surfaceDark,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 8,
      titleTextStyle: GoogleFonts.inter(
        color: AppColors.textPrimaryDark,
        fontWeight: FontWeight.w600,
        fontSize: 20,
      ),
      contentTextStyle: GoogleFonts.inter(
        color: AppColors.textSecondaryDark,
        fontSize: 16,
      ),
    ),
  );
}