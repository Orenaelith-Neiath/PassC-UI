import 'package:material_ui/material_ui.dart';

/// Sistema cromático: estrictamente blanco, negro y grises.
@immutable
class LiquidPalette {
  const LiquidPalette({
    required this.base,
    required this.surface,
    required this.highlight,
    required this.shadow,
    required this.ink,
    required this.inkMuted,
    required this.onInk,
  });

  /// Fondo de la página.
  final Color base;

  /// Color del material.
  final Color surface;

  /// Luz ambiental: el lado iluminado del relieve.
  final Color highlight;

  /// Lado en sombra del relieve.
  final Color shadow;

  /// Tipografía e iconos.
  final Color ink;
  final Color inkMuted;

  /// Contenido sobre superficies rellenas de [ink].
  final Color onInk;

  static const light = LiquidPalette(
    base: Color(0xFFE6E6E6),
    surface: Color(0xFFEBEBEB),
    highlight: Color(0xFFFFFFFF),
    shadow: Color(0xFFB4B4B4),
    ink: Color(0xFF111111),
    inkMuted: Color(0xFF5A5A5A),
    onInk: Color(0xFFF2F2F2),
  );

  static const dark = LiquidPalette(
    base: Color(0xFF0C0C0C),
    surface: Color(0xFF131313),
    highlight: Color(0xFF2A2A2A),
    shadow: Color(0xFF000000),
    ink: Color(0xFFF2F2F2),
    inkMuted: Color(0xFFA0A0A0),
    onInk: Color(0xFF0C0C0C),
  );

  static LiquidPalette lerp(LiquidPalette a, LiquidPalette b, double t) {
    return LiquidPalette(
      base: Color.lerp(a.base, b.base, t)!,
      surface: Color.lerp(a.surface, b.surface, t)!,
      highlight: Color.lerp(a.highlight, b.highlight, t)!,
      shadow: Color.lerp(a.shadow, b.shadow, t)!,
      ink: Color.lerp(a.ink, b.ink, t)!,
      inkMuted: Color.lerp(a.inkMuted, b.inkMuted, t)!,
      onInk: Color.lerp(a.onInk, b.onInk, t)!,
    );
  }
}