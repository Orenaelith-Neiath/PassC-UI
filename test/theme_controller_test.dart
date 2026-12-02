import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:passc_ui/passc_ui.dart';

void main() {
  test('arranca en automático y traduce cada modo a ThemeMode', () {
    final c = PassCThemeController();
    expect(c.mode, PassCMode.system);
    expect(c.themeMode, ThemeMode.system);

    c.set(PassCMode.day);
    expect(c.themeMode, ThemeMode.light);

    c.set(PassCMode.night);
    expect(c.themeMode, ThemeMode.dark);
  });

  test('notifica solo cuando el modo cambia', () {
    final c = PassCThemeController();
    var calls = 0;
    c.addListener(() => calls++);

    c.set(PassCMode.night);
    c.set(PassCMode.night);
    c.set(PassCMode.day);

    expect(calls, 2);
  });

  test('toggle alterna a partir del brillo que se ve', () {
    final c = PassCThemeController();
    c.toggle(Brightness.dark);
    expect(c.mode, PassCMode.day);
    c.toggle(Brightness.light);
    expect(c.mode, PassCMode.night);
  });

  testWidgets('el interruptor cambia el tema de día a noche', (tester) async {
    final controller = PassCThemeController(PassCMode.day);
    await tester.pumpWidget(
      PassCThemeScope(
        controller: controller,
        builder: (context, light, dark, mode) => MaterialApp(
          theme: light,
          darkTheme: dark,
          themeMode: mode,
          home: Scaffold(
            body: Center(child: PassCThemeSwitch(controller: controller)),
          ),
        ),
      ),
    );

    Brightness visible() =>
        Theme.of(tester.element(find.byType(PassCThemeSwitch))).brightness;

    expect(visible(), Brightness.light);

    await tester.tap(find.byType(PassCThemeSwitch));
    await tester.pumpAndSettle();

    expect(controller.mode, PassCMode.night);
    expect(visible(), Brightness.dark);
  });
}