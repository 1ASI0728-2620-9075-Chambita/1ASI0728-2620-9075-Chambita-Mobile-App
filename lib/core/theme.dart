import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Colors of the Chambita mock-ups (Claude Design canvas, 6.4).
class ChambitaColors {
  static const ink = Color(0xFF1E2A3B);
  static const muted = Color(0xFF475467);
  static const softText = Color(0xFF344054);
  static const line = Color(0xFFEAECF0);
  static const inputLine = Color(0xFFD0D5DD);
  static const page = Color(0xFFF9FAFB);
  static const primary = Color(0xFFC2410C);
  static const brand = Color(0xFFFF6B2C);
  static const orangeSoft = Color(0xFFFFF6F0);
  static const orangeChip = Color(0xFFFFE4D6);
  static const orangeInk = Color(0xFF7A2E0E);
  static const blue = Color(0xFF2E5BDB);
  static const blueSoft = Color(0xFFDCE7FF);
  static const blueBg = Color(0xFFEFF4FF);
  static const blueInk = Color(0xFF1E3A8A);
  static const green = Color(0xFF067647);
  static const greenSoft = Color(0xFFD1FADF);
  static const greenInk = Color(0xFF054F31);
  static const red = Color(0xFFB42318);
  static const redBg = Color(0xFFFEF3F2);
  static const grey = Color(0xFFF2F4F7);
}

ThemeData buildChambitaTheme({bool useGoogleFonts = true}) {
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: ChambitaColors.primary,
      primary: ChambitaColors.primary,
      onPrimary: Colors.white,
      surface: Colors.white,
      onSurface: ChambitaColors.ink,
      error: ChambitaColors.red,
    ),
    scaffoldBackgroundColor: Colors.white,
  );
  final textTheme = useGoogleFonts ? GoogleFonts.notoSansTextTheme(base.textTheme) : base.textTheme;
  final border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(8),
    borderSide: const BorderSide(color: ChambitaColors.inputLine),
  );
  return base.copyWith(
    textTheme: textTheme.apply(bodyColor: ChambitaColors.ink, displayColor: ChambitaColors.ink),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: ChambitaColors.ink,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: border,
      enabledBorder: border,
      focusedBorder: border.copyWith(borderSide: const BorderSide(color: ChambitaColors.primary, width: 2)),
      errorBorder: border.copyWith(borderSide: const BorderSide(color: ChambitaColors.red)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      helperMaxLines: 3,
      errorMaxLines: 3,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: ChambitaColors.primary,
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(52),
        shape: const StadiumBorder(),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: ChambitaColors.primary,
        side: const BorderSide(color: ChambitaColors.primary),
        minimumSize: const Size(48, 48),
        shape: const StadiumBorder(),
        textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: ChambitaColors.primary,
        minimumSize: const Size(48, 48),
        textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
      ),
    ),
    navigationBarTheme: const NavigationBarThemeData(
      backgroundColor: Colors.white,
      indicatorColor: ChambitaColors.orangeChip,
      height: 72,
    ),
    chipTheme: const ChipThemeData(
      backgroundColor: ChambitaColors.grey,
      selectedColor: ChambitaColors.orangeChip,
      side: BorderSide.none,
      shape: StadiumBorder(),
      labelStyle: TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: ChambitaColors.ink),
    ),
    snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating, backgroundColor: ChambitaColors.ink),
  );
}
