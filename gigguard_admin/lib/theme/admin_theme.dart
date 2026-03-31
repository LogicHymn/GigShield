import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminColors {
  static const Color accent = Color(0xFF00E676);
  static const Color bg = Color(0xFF0B0C10);
  static const Color card = Color(0xFF15161C);
  static const Color border = Color(0xFF2A2D36);
}

ThemeData adminDarkTheme() {
  final base = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AdminColors.bg,
    colorScheme: ColorScheme.fromSeed(seedColor: AdminColors.accent, brightness: Brightness.dark),
    cardTheme: CardThemeData(
      color: AdminColors.card,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: AdminColors.border),
      ),
    ),
    appBarTheme: const AppBarTheme(backgroundColor: AdminColors.bg, elevation: 0, centerTitle: true),
  );
  return base.copyWith(textTheme: GoogleFonts.dmSansTextTheme(base.textTheme));
}
