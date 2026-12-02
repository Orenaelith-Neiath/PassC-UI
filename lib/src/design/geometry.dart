import 'package:material_ui/material_ui.dart';

/// Geometría orgánica controlada: esquinas continuas, sin aristas agresivas.
abstract final class LiquidGeometry {
  static const double radiusS = 14;
  static const double radiusM = 22;
  static const double radiusL = 32;

  /// Superelipse: la curva se funde con el lado recto. Si tu versión de
  /// Flutter no la trae, cambia esta línea por RoundedRectangleBorder.
  static ShapeBorder shape(double radius) =>
      RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(radius));
}