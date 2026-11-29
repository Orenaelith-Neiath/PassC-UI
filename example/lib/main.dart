import 'package:material_ui/material_ui.dart';
import 'package:passc_ui/passc_ui.dart';

void main() => runApp(const ExampleApp());

/// Handler falso: aquí cada frontend real llamará a su propio backend.
class FakeLoginHandler implements LoginHandler {
  @override
  Future<LoginResult> login(LoginCredentials c) async {
    await Future<void>.delayed(const Duration(seconds: 1));
    if (c.email == 'ana@example.com' && c.password == 'secreto') {
      return const LoginSuccess({'accessToken': 'demo'});
    }
    return const LoginFailure('Credenciales inválidas');
  }
}

class ExampleApp extends StatelessWidget {
  const ExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PassC UI example',
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: PassCLoginForm(
              handler: FakeLoginHandler(),
              onSuccess: (_) => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Sesión iniciada')),
              ),
            ),
          ),
        ),
      ),
    );
  }
}