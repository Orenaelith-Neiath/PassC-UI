import 'package:material_ui/material_ui.dart';

/// Modo visual de PassC UI.
enum PassCMode {
  /// Superficies blancas, tipografía negra.
  day,

  /// Superficies negras, tipografía blanca.
  night,

  /// Sigue la configuración del sistema.
  system,
}

/// Interfaz para cambiar entre modo día, noche y automático desde la app que
/// usa la UI. Guardar la preferencia (si se desea) es cosa de esa app.
///
/// ```dart
/// final theme = PassCThemeController();
/// theme.set(PassCMode.night);
/// ```
class PassCThemeController extends ChangeNotifier {
  PassCThemeController([PassCMode initial = PassCMode.system]) : _mode = initial;

  PassCMode _mode;

  PassCMode get mode => _mode;

  /// El mismo modo, en el vocabulario de Flutter.
  ThemeMode get themeMode => switch (_mode) {
    PassCMode.day => ThemeMode.light,
    PassCMode.night => ThemeMode.dark,
    PassCMode.system => ThemeMode.system,
  };

  /// Fija el modo. No notifica si no cambia.
  void set(PassCMode mode) {
    if (mode == _mode) return;
    _mode = mode;
    notifyListeners();
  }

  /// Alterna día/noche a partir del brillo que se está viendo realmente
  /// (útil cuando el modo es [PassCMode.system]).
  void toggle(Brightness visible) =>
      set(visible == Brightness.dark ? PassCMode.day : PassCMode.night);
}