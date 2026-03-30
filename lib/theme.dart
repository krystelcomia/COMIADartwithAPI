import 'package:flutter/material.dart';

// ─── Palette ───────────────────────────────────────────────────────────────
const kBg          = Color(0xFF0A0A0F);   // deep almost-black
const kSurface     = Color(0xFF14141C);   // card surface
const kGlass       = Color(0x1AFFFFFF);   // frosted glass tint
const kBorder      = Color(0x22FFFFFF);   // subtle white border
const kAccent      = Color(0xFF7B6EF6);   // soft indigo-violet
const kAccentGlow  = Color(0x337B6EF6);   // accent glow layer
const kTextPrimary = Color(0xFFF0F0F5);
const kTextMuted   = Color(0xFF6E6E88);
const kRed         = Color(0xFFE05C6A);

// ─── Theme ─────────────────────────────────────────────────────────────────
ThemeData buildAppTheme() {
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: kBg,
    fontFamily: 'Courier', // monospace for a techy edge
    colorScheme: const ColorScheme.dark(
      primary: kAccent,
      onPrimary: kTextPrimary,
      surface: kSurface,
      onSurface: kTextPrimary,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        fontFamily: 'Courier',
        fontSize: 15,
        fontWeight: FontWeight.bold,
        color: kTextPrimary,
        letterSpacing: 2,
      ),
      iconTheme: IconThemeData(color: kTextMuted, size: 20),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: kGlass,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: kBorder),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: kBorder),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: kAccent, width: 1.5),
      ),
      labelStyle: const TextStyle(color: kTextMuted, fontSize: 13, letterSpacing: 1),
      hintStyle: const TextStyle(color: kTextMuted, fontSize: 13),
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: kAccent,
        foregroundColor: kTextPrimary,
        elevation: 0,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: const TextStyle(
          fontFamily: 'Courier',
          fontSize: 13,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.5,
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: kTextMuted,
        textStyle: const TextStyle(
          fontFamily: 'Courier',
          fontSize: 12,
          letterSpacing: 1,
        ),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: kSurface,
      contentTextStyle: const TextStyle(
        color: kTextPrimary,
        fontFamily: 'Courier',
        fontSize: 12,
        letterSpacing: 0.5,
      ),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: kBorder),
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: kAccent,
      foregroundColor: kTextPrimary,
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    dividerTheme: const DividerThemeData(
      color: kBorder,
      thickness: 1,
      space: 1,
    ),
  );
}
