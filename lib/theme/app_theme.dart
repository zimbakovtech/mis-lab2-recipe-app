import 'package:material_ui/material_ui.dart';

abstract final class AppTheme {
  static final light = _build(
    const ColorScheme.light(
      primary: Color(0xFF171717),
      onPrimary: Color(0xFFFAFAFA),
      secondary: Color(0xFF171717),
      onSecondary: Color(0xFFFAFAFA),
      surface: Color(0xFFFAFAFA),
      onSurface: Color(0xFF171717),
      onSurfaceVariant: Color(0xFF737373),
      surfaceContainerLow: Color(0xFFFFFFFF),
      surfaceContainerHighest: Color(0xFFF0F0F0),
      outline: Color(0xFFA3A3A3),
      outlineVariant: Color(0xFFE5E5E5),
    ),
  );

  static final dark = _build(
    const ColorScheme.dark(
      primary: Color(0xFFF5F5F5),
      onPrimary: Color(0xFF171717),
      secondary: Color(0xFFF5F5F5),
      onSecondary: Color(0xFF171717),
      surface: Color(0xFF0F0F0F),
      onSurface: Color(0xFFF5F5F5),
      onSurfaceVariant: Color(0xFFA3A3A3),
      surfaceContainerLow: Color(0xFF1A1A1A),
      surfaceContainerHighest: Color(0xFF262626),
      outline: Color(0xFF737373),
      outlineVariant: Color(0xFF2A2A2A),
    ),
  );

  static ThemeData _build(ColorScheme scheme) {
    final base = ThemeData(colorScheme: scheme);
    final radius = BorderRadius.circular(12);

    OutlineInputBorder inputBorder(Color color) {
      return OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: color),
      );
    }

    return base.copyWith(
      scaffoldBackgroundColor: scheme.surface,
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: base.textTheme.titleLarge?.copyWith(
          color: scheme.onSurface,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        color: scheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(color: scheme.outlineVariant),
        ),
      ),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: scheme.surfaceContainerLow,
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
        hintStyle: TextStyle(color: scheme.onSurfaceVariant),
        prefixIconColor: scheme.onSurfaceVariant,
        suffixIconColor: scheme.onSurfaceVariant,
        border: inputBorder(scheme.outlineVariant),
        enabledBorder: inputBorder(scheme.outlineVariant),
        focusedBorder: inputBorder(scheme.onSurface),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: scheme.onSurface,
          minimumSize: const Size.fromHeight(48),
          side: BorderSide(color: scheme.outlineVariant),
          shape: RoundedRectangleBorder(borderRadius: radius),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: scheme.outlineVariant,
        thickness: 1,
        space: 1,
      ),
    );
  }
}
