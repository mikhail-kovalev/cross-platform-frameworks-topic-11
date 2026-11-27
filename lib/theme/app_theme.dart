import 'package:flutter/material.dart';

class AppTheme {
  static final light = _build(Brightness.light);
  static final dark = _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final scheme =
        ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: brightness,
        ).copyWith(
          surface: isDark ? const Color(0xff141820) : Colors.white,
          onSurface: isDark ? const Color(0xffeef1f7) : const Color(0xff20242a),
          primary: isDark ? const Color(0xffa9c7ff) : Colors.blue.shade700,
        );
    final base = ThemeData(colorScheme: scheme, useMaterial3: true);
    final cardColor = isDark ? const Color(0xff222933) : Colors.white;
    final buttonColor = isDark ? scheme.primary : Colors.black;
    final buttonText = isDark ? const Color(0xff122438) : Colors.white;
    final iconColor = isDark ? const Color(0xffbbc6d5) : Colors.black87;

    return base.copyWith(
      scaffoldBackgroundColor: scheme.surface,
      appBarTheme: AppBarThemeData(
        backgroundColor: isDark ? const Color(0xff223e62) : scheme.primary,
        foregroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
      ),
      textTheme: base.textTheme.apply(
        bodyColor: scheme.onSurface,
        displayColor: scheme.onSurface,
      ),
      cardTheme: CardThemeData(
        color: cardColor,
        surfaceTintColor: Colors.transparent,
      ),
      iconTheme: IconThemeData(color: iconColor),
      listTileTheme: ListTileThemeData(iconColor: scheme.primary),
      inputDecorationTheme: InputDecorationThemeData(
        prefixIconColor: iconColor,
        suffixIconColor: iconColor,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: scheme.surface,
        surfaceTintColor: Colors.transparent,
        indicatorColor: Colors.transparent,
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? scheme.primary
                : iconColor,
          ),
        ),
      ),
      dialogTheme: DialogThemeData(backgroundColor: cardColor),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonColor,
          foregroundColor: buttonText,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: scheme.onSurface),
      ),
    );
  }
}
