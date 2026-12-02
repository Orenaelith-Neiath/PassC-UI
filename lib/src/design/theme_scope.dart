import 'package:material_ui/material_ui.dart';

import 'theme.dart';
import 'theme_controller.dart';

/// Reconstruye la app cuando cambia el modo. Se coloca por encima de
/// `MaterialApp`:
///
/// ```dart
/// PassCThemeScope(
///   controller: theme,
///   builder: (context, light, dark, mode) => MaterialApp.router(
///     theme: light,
///     darkTheme: dark,
///     themeMode: mode,
///     routerConfig: router,
///   ),
/// )
/// ```
class PassCThemeScope extends StatelessWidget {
  const PassCThemeScope({
    required this.controller,
    required this.builder,
    super.key,
  });

  final PassCThemeController controller;
  final Widget Function(
      BuildContext context,
      ThemeData light,
      ThemeData dark,
      ThemeMode mode,
      )
  builder;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) => builder(
        context,
        PassCTheme.light(),
        PassCTheme.dark(),
        controller.themeMode,
      ),
    );
  }
}