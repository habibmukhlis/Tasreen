import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'tarseen_theme.dart';

class AppTheme {
  static const Color primaryGreen = TarseenColors.primary;
  static const Color primaryBlue = TarseenColors.primary;
  static const Color accentAmber = TarseenColors.tertiary;
  static const Color backgroundLight = TarseenColors.background;
  static const Color cardSurface = TarseenColors.surface;
  static const Color textDark = TarseenColors.ink;
  static const Color textMuted = TarseenColors.ink2;

  static ThemeData lightTheme() {
    return ThemeData(
      useMaterial3: true,
      splashFactory: InkRipple.splashFactory,
      colorScheme: ColorScheme.fromSeed(
        seedColor: TarseenColors.primary,
        primary: TarseenColors.primary,
        secondary: TarseenColors.tertiary,
        surface: TarseenColors.surface,
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: TarseenColors.background,
      appBarTheme: const AppBarTheme(
        backgroundColor: TarseenColors.surface,
        foregroundColor: TarseenColors.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      textTheme: GoogleFonts.plusJakartaSansTextTheme().copyWith(
        displayLarge: GoogleFonts.bricolageGrotesque(
          fontSize: 34,
          fontWeight: FontWeight.w800,
          color: TarseenColors.ink,
        ),
        headlineLarge: GoogleFonts.bricolageGrotesque(
          fontSize: 28,
          fontWeight: FontWeight.w700,
          color: TarseenColors.ink,
        ),
        headlineMedium: GoogleFonts.bricolageGrotesque(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: TarseenColors.ink,
        ),
        headlineSmall: GoogleFonts.bricolageGrotesque(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: TarseenColors.ink,
        ),
        bodyLarge: GoogleFonts.plusJakartaSans(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: TarseenColors.ink,
        ),
        bodyMedium: GoogleFonts.plusJakartaSans(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: TarseenColors.ink2,
        ),
      ),
      cardTheme: CardThemeData(
        color: TarseenColors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: TarseenColors.line),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: TarseenColors.surface,
        indicatorColor: TarseenColors.primarySoft,
        elevation: 0,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: TarseenColors.onPrimarySoft,
            );
          }
          return const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: TarseenColors.ink2,
          );
        }),
      ),
      navigationRailTheme: const NavigationRailThemeData(
        backgroundColor: TarseenColors.surface,
        indicatorColor: TarseenColors.primarySoft,
        selectedIconTheme: IconThemeData(color: TarseenColors.onPrimarySoft),
        unselectedIconTheme: IconThemeData(color: TarseenColors.ink2),
        selectedLabelTextStyle: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: TarseenColors.onPrimarySoft,
        ),
        unselectedLabelTextStyle: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: TarseenColors.ink2,
        ),
      ),
    );
  }
}
