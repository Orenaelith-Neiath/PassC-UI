import 'package:material_ui/material_ui.dart';

/// Movimiento con función: responde a la interacción, no decora.
abstract final class LiquidMotion {
  static const press = Duration(milliseconds: 140);
  static const enter = Duration(milliseconds: 420);

  static const Curve settle = Curves.easeOutCubic;

  /// Respeta "reducir movimiento" del sistema.
  static Duration of(BuildContext context, Duration duration) =>
      MediaQuery.disableAnimationsOf(context) ? Duration.zero : duration;
}