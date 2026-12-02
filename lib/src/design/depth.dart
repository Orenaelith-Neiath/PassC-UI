/// Profundidad: positivo = relieve, negativo = hundido, 0 = plano.
abstract final class LiquidDepth {
  /// Distancia base de la sombra, en píxeles.
  static const double distance = 6;

  // Relieve
  static const double rest = 1;
  static const double hover = 1.15;
  static const double pressed = -1;
  static const double disabled = 0.3;

  /// Relieve suave para piezas pequeñas (ej. la perilla de un interruptor).
  static const double knob = 0.45;

  // Hundido (campos, pistas)
  static const double inset = -0.8;
  static const double insetFocus = -1;
  static const double insetDisabled = -0.3;
}