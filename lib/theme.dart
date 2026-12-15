import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Modern obsidian-slate + luminous teal & warm amber design tokens.
class Palette {
  static const bg = Color(0xFF070E14);
  static const bgElevated = Color(0xFF0B1620);
  static const surface = Color(0xFF101E2B);
  static const surfaceHover = Color(0xFF152838);

  static const ink = Color(0xFFF1F7FA);
  static const inkSoft = Color(0xFFA0B5C4);
  static const inkMuted = Color(0xFF6F889B);

  static const teal = Color(0xFF14B8A6);
  static const cyan = Color(0xFF22D3EE);
  static const tealGlow = Color(0xFF0D9488);
  static const tealSoft = Color(0xFF0F2C33);

  static const amber = Color(0xFFF59E0B);
  static const amberLight = Color(0xFFFBBF24);
  static const amberSoft = Color(0xFF2B2110);

  static const emerald = Color(0xFF10B981);
  static const indigo = Color(0xFF6366F1);
  static const rose = Color(0xFFF43F5E);

  static const line = Color(0xFF1C3142);
  static const lineStrong = Color(0xFF2E4D66);
  static const glass = Color(0xCC0B1620);

  static const heroGradient = LinearGradient(
    colors: [teal, cyan, amberLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const tealGradient = LinearGradient(
    colors: [teal, cyan],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const amberGradient = LinearGradient(
    colors: [amber, amberLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

/// Bricolage Grotesque for expressive headings, Plus Jakarta Sans for clean UI
/// and reading text, and JetBrains Mono for metrics, dates, and code tags.
class AppText {
  static TextStyle display(
    double size, {
    Color color = Palette.ink,
    FontWeight w = FontWeight.w700,
    double h = 1.08,
    double ls = -0.5,
  }) =>
      GoogleFonts.bricolageGrotesque(
        fontSize: size,
        fontWeight: w,
        height: h,
        letterSpacing: ls,
        color: color,
      );

  static TextStyle ui(
    double size, {
    Color color = Palette.ink,
    FontWeight w = FontWeight.w600,
    double h = 1.3,
    double ls = 0,
  }) =>
      GoogleFonts.plusJakartaSans(
        fontSize: size,
        fontWeight: w,
        height: h,
        letterSpacing: ls,
        color: color,
      );

  static TextStyle body(
    double size, {
    Color color = Palette.inkSoft,
    FontWeight w = FontWeight.w400,
    double h = 1.65,
  }) =>
      GoogleFonts.plusJakartaSans(
        fontSize: size,
        fontWeight: w,
        height: h,
        color: color,
      );

  static TextStyle mono(
    double size, {
    Color color = Palette.cyan,
    FontWeight w = FontWeight.w500,
    double h = 1.3,
    double ls = 0.4,
  }) =>
      GoogleFonts.jetBrainsMono(
        fontSize: size,
        fontWeight: w,
        height: h,
        letterSpacing: ls,
        color: color,
      );
}

ThemeData buildTheme() {
  final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(14));
  const padding = EdgeInsets.symmetric(horizontal: 24, vertical: 18);

  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Palette.teal,
      brightness: Brightness.dark,
    ).copyWith(
      primary: Palette.teal,
      onPrimary: Palette.bg,
      secondary: Palette.amber,
      surface: Palette.surface,
      onSurface: Palette.ink,
    ),
    scaffoldBackgroundColor: Palette.bg,
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: Palette.teal,
        foregroundColor: Palette.bg,
        padding: padding,
        shape: shape,
        elevation: 0,
        textStyle: AppText.ui(15, w: FontWeight.w700),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: Palette.ink,
        padding: padding,
        shape: shape,
        side: const BorderSide(color: Palette.lineStrong, width: 1.3),
        textStyle: AppText.ui(15, w: FontWeight.w600),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: Palette.inkSoft,
        shape: shape,
        textStyle: AppText.ui(14.5, w: FontWeight.w600),
      ),
    ),
  );
}
