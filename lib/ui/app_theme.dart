import 'package:material_ui/material_ui.dart';

class EmpireColors {
  static const ink = Color(0xFF0B1110);
  static const forest = Color(0xFF14231F);
  static const panel = Color(0xFF1D211A);
  static const gold = Color(0xFFD9B66F);
  static const goldMuted = Color(0xFF9E8756);
  static const ivory = Color(0xFFF1E9D8);
  static const muted = Color(0xFFAAA99E);
  static const line = Color(0xFF454437);
}

ThemeData buildEmpireTheme() {
  final scheme = ColorScheme.fromSeed(seedColor: EmpireColors.gold, brightness: Brightness.dark);
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: EmpireColors.ink,
    colorScheme: scheme.copyWith(primary: EmpireColors.gold, secondary: const Color(0xFF789181), surface: EmpireColors.panel),
    appBarTheme: const AppBarTheme(backgroundColor: EmpireColors.ink, foregroundColor: EmpireColors.ivory, elevation: 0),
    cardTheme: CardThemeData(
      color: EmpireColors.panel,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18), side: const BorderSide(color: EmpireColors.line, width: .55)),
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(color: EmpireColors.ivory, fontSize: 34, fontWeight: FontWeight.w700, height: 1.08, letterSpacing: -.8),
      headlineMedium: TextStyle(color: EmpireColors.ivory, fontSize: 25, fontWeight: FontWeight.w700),
      titleLarge: TextStyle(color: EmpireColors.ivory, fontSize: 18, fontWeight: FontWeight.w700),
      bodyLarge: TextStyle(color: EmpireColors.ivory, height: 1.5),
      bodyMedium: TextStyle(color: EmpireColors.muted, height: 1.45),
    ),
    filledButtonTheme: FilledButtonThemeData(style: FilledButton.styleFrom(
      backgroundColor: EmpireColors.gold, foregroundColor: EmpireColors.ink,
      textStyle: const TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1),
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 17),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
    )),
    outlinedButtonTheme: OutlinedButtonThemeData(style: OutlinedButton.styleFrom(
      foregroundColor: EmpireColors.ivory, side: const BorderSide(color: EmpireColors.line),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
    )),
  );
}
