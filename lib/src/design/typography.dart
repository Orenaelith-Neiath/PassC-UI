import 'package:material_ui/material_ui.dart';

/// Tipografía ligera y legible. Los colores los pone el tema.
abstract final class LiquidTypography {
  static TextTheme textTheme() => const TextTheme(
    displayMedium: TextStyle(
      fontSize: 52,
      fontWeight: FontWeight.w300,
      letterSpacing: -1.2,
      height: 1.1,
    ),
    headlineSmall: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.w400,
      letterSpacing: -0.2,
    ),
    titleMedium: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.1,
    ),
    bodyLarge: TextStyle(fontSize: 17, fontWeight: FontWeight.w400, height: 1.5),
    bodyMedium: TextStyle(fontSize: 15, fontWeight: FontWeight.w400, height: 1.45),
    labelLarge: TextStyle(
      fontSize: 15,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.3,
    ),
  );
}