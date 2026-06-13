import 'package:flutter/cupertino.dart';

/// Paleta de colores y configuración de tema para estilo nativo iOS.
/// Basado en las Human Interface Guidelines (HIG) de Apple.
class AppColors {
  AppColors._();

  // ── iOS System Colors ──────────────────────────────────────────────────────
  static const Color systemBlue   = Color(0xFF007AFF);
  static const Color systemGreen  = Color(0xFF34C759);
  static const Color systemRed    = Color(0xFFFF3B30);
  static const Color systemOrange = Color(0xFFFF9500);
  static const Color systemPurple = Color(0xFFAF52DE);
  static const Color systemTeal   = Color(0xFF5AC8FA);

  // ── Backgrounds (modo claro) ───────────────────────────────────────────────
  static const Color systemBackground          = Color(0xFFFFFFFF);
  static const Color secondarySystemBackground = Color(0xFFF2F2F7);
  static const Color tertiarySystemBackground  = Color(0xFFFFFFFF);

  // ── Backgrounds (modo oscuro) ──────────────────────────────────────────────
  static const Color systemBackgroundDark          = Color(0xFF000000);
  static const Color secondarySystemBackgroundDark = Color(0xFF1C1C1E);
  static const Color tertiarySystemBackgroundDark  = Color(0xFF2C2C2E);

  // ── Labels ────────────────────────────────────────────────────────────────
  static const Color label          = Color(0xFF000000);
  static const Color labelDark      = Color(0xFFFFFFFF);
  static const Color secondaryLabel = Color(0xFF3C3C43);

  // ── Cupertino Theme ───────────────────────────────────────────────────────

  /// Tema Cupertino claro — úsalo en modo claro del sistema.
  static const CupertinoThemeData lightTheme = CupertinoThemeData(
    brightness: Brightness.light,
    primaryColor: systemBlue,
    scaffoldBackgroundColor: secondarySystemBackground,
    barBackgroundColor: CupertinoColors.systemBackground,
    textTheme: CupertinoTextThemeData(
      primaryColor: systemBlue,
      navTitleTextStyle: TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w600,
        color: label,
        letterSpacing: -0.4,
      ),
      navLargeTitleTextStyle: TextStyle(
        fontSize: 34,
        fontWeight: FontWeight.bold,
        color: label,
        letterSpacing: -0.5,
      ),
    ),
  );

  /// Tema Cupertino oscuro — úsalo en modo oscuro del sistema.
  static const CupertinoThemeData darkTheme = CupertinoThemeData(
    brightness: Brightness.dark,
    primaryColor: systemBlue,
    scaffoldBackgroundColor: systemBackgroundDark,
    barBackgroundColor: Color(0xFF1C1C1E),
    textTheme: CupertinoTextThemeData(
      primaryColor: systemBlue,
      navTitleTextStyle: TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w600,
        color: labelDark,
        letterSpacing: -0.4,
      ),
      navLargeTitleTextStyle: TextStyle(
        fontSize: 34,
        fontWeight: FontWeight.bold,
        color: labelDark,
        letterSpacing: -0.5,
      ),
    ),
  );

  /// Retorna el tema según la configuración actual del sistema.
  static CupertinoThemeData resolveTheme(Brightness brightness) =>
      brightness == Brightness.dark ? darkTheme : lightTheme;
}
