import 'package:material_ui/material_ui.dart';

import '../theme_controller.dart';
import 'liquid_switch.dart';

/// Botón listo para alternar entre modo día y noche. La app que usa la UI lo
/// coloca donde quiera y le pasa su [PassCThemeController].
class PassCThemeSwitch extends StatelessWidget {
  const PassCThemeSwitch({
    required this.controller,
    this.label = 'Modo noche',
    super.key,
  });

  final PassCThemeController controller;

  /// Texto para lectores de pantalla.
  final String label;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return LiquidSwitch(
      value: brightness == Brightness.dark,
      onChanged: (_) => controller.toggle(brightness),
      label: label,
      offIcon: Icons.light_mode,
      onIcon: Icons.dark_mode,
    );
  }
}