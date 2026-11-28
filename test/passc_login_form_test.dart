import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:passc_ui/passc_ui.dart';

class _FakeHandler implements LoginHandler {
  _FakeHandler(this.result);
  final LoginResult result;
  LoginCredentials? received;

  @override
  Future<LoginResult> login(LoginCredentials c) async {
    received = c;
    return result;
  }
}

Widget _wrap(Widget child) =>
    MaterialApp(home: Scaffold(body: Center(child: child)));

void main() {
  testWidgets('no llama al handler con campos vacíos', (tester) async {
    final handler = _FakeHandler(const LoginSuccess());
    await tester.pumpWidget(_wrap(PassCLoginForm(handler: handler)));

    await tester.tap(find.byType(FilledButton));
    await tester.pump();

    expect(handler.received, isNull);
    expect(find.text('Campo obligatorio'), findsNWidgets(2));
  });

  testWidgets('envía credenciales y muestra el error del handler', (tester) async {
    final handler = _FakeHandler(const LoginFailure('Credenciales inválidas'));
    await tester.pumpWidget(_wrap(PassCLoginForm(handler: handler)));

    await tester.enterText(find.byType(TextFormField).first, ' ana@example.com ');
    await tester.enterText(find.byType(TextFormField).last, 'secreto');
    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();

    expect(handler.received?.email, 'ana@example.com');
    expect(handler.received?.password, 'secreto');
    expect(find.text('Credenciales inválidas'), findsOneWidget);
  });

  testWidgets('llama onSuccess con la respuesta del handler', (tester) async {
    LoginSuccess? received;
    final handler = _FakeHandler(const LoginSuccess({'accessToken': 'abc'}));
    await tester.pumpWidget(
      _wrap(PassCLoginForm(handler: handler, onSuccess: (r) => received = r)),
    );

    await tester.enterText(find.byType(TextFormField).first, 'ana@example.com');
    await tester.enterText(find.byType(TextFormField).last, 'secreto');
    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();

    expect(received?.data['accessToken'], 'abc');
  });
}