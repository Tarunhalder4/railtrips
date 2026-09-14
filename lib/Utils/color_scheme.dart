import 'package:flutter/material.dart';

class ThemeColor{

  static const light = ColorScheme(
    brightness: Brightness.light,

    primary: Color(0xFF1565C0),
    onPrimary: Color(0xFFFFFFFF),

    primaryContainer: Color(0xFFD6E4FF),
    onPrimaryContainer: Color(0xFF001A41),

    secondary: Color(0xFFFF9800),
    onSecondary: Color(0xFF000000),

    secondaryContainer: Color(0xFFFFDDB3),
    onSecondaryContainer: Color(0xFF2A1800),

    tertiary: Color(0xFF006A6A),
    onTertiary: Color(0xFFFFFFFF),

    tertiaryContainer: Color(0xFF6FF7F7),
    onTertiaryContainer: Color(0xFF002020),

    error: Color(0xFFBA1A1A),
    onError: Color(0xFFFFFFFF),

    errorContainer: Color(0xFFFFDAD6),
    onErrorContainer: Color(0xFF410002),

    surface: Color(0xFFFBF8FF),
    onSurface: Color(0xFF1A1B20),

    surfaceContainer: Color(0xFFEFEDF4),

    outline: Color(0xFF74777F),
    outlineVariant: Color(0xFFC4C6D0),
  );


  static const dark = ColorScheme(
    brightness: Brightness.dark,

    // Primary
    primary: Color(0xFF9ECAFF),
    onPrimary: Color(0xFF00315F),

    primaryContainer: Color(0xFF00497D),
    onPrimaryContainer: Color(0xFFD6E4FF),

    // Secondary
    secondary: Color(0xFFFFB95C),
    onSecondary: Color(0xFF462A00),

    secondaryContainer: Color(0xFF654000),
    onSecondaryContainer: Color(0xFFFFDDB3),

    // Tertiary
    tertiary: Color(0xFF4DDADA),
    onTertiary: Color(0xFF003737),

    tertiaryContainer: Color(0xFF005050),
    onTertiaryContainer: Color(0xFF6FF7F7),

    // Error
    error: Color(0xFFFFB4AB),
    onError: Color(0xFF690005),

    errorContainer: Color(0xFF93000A),
    onErrorContainer: Color(0xFFFFDAD6),

    // Surface
    surface: Color(0xFF121318),
    onSurface: Color(0xFFE3E2E9),

    // Outline
    outline: Color(0xFF8E9099),
    outlineVariant: Color(0xFF44474E),

    // Other
    shadow: Color(0xFF000000),
    scrim: Color(0xFF000000),

    inverseSurface: Color(0xFFE3E2E9),
    onInverseSurface: Color(0xFF2F3036),
    inversePrimary: Color(0xFF0061A4),
  );


}