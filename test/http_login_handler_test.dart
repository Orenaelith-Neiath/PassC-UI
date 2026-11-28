import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:passc_ui/passc_ui.dart';

final _url = Uri.parse('https://api.example.com/auth/login');
const _creds = LoginCredentials(email: 'ana@example.com', password: 'secreto');

HttpLoginHandler _handler(
    MockClientHandler fn, {
      Map<String, String> headers = const {},
    }) =>
    HttpLoginHandler(_url, client: MockClient(fn), headers: headers);

void main() {
  test('2xx devuelve éxito y envía el cuerpo JSON esperado', () async {
    late http.Request sent;
    final handler = _handler((req) async {
      sent = req;
      return http.Response('{}', 200);
    });

    final result = await handler.login(_creds);

    expect(result, isA<LoginSuccess>());
    expect(sent.method, 'POST');
    expect(sent.headers['Content-Type'], contains('application/json'));
    expect(
      jsonDecode(sent.body),
      {'email': 'ana@example.com', 'password': 'secreto'},
    );
  });

  test('el éxito expone la respuesta del servidor', () async {
    final handler = _handler(
          (_) async => http.Response('{"accessToken":"abc","user":{}}', 200),
    );
    final result = await handler.login(_creds);
    expect((result as LoginSuccess).data['accessToken'], 'abc');
  });

  test('envía las cabeceras extra', () async {
    late http.Request sent;
    final handler = _handler(
          (req) async {
        sent = req;
        return http.Response('{}', 200);
      },
      headers: const {'x-token-delivery': 'body'},
    );
    await handler.login(_creds);
    expect(sent.headers['x-token-delivery'], 'body');
  });

  test('4xx usa el mensaje del servidor si existe', () async {
    final handler = _handler(
          (_) async => http.Response('{"error":"Cuenta bloqueada"}', 401),
    );
    final result = await handler.login(_creds);
    expect((result as LoginFailure).message, 'Cuenta bloqueada');
  });

  test('4xx sin mensaje usa el texto por defecto', () async {
    final handler = _handler((_) async => http.Response('', 401));
    final result = await handler.login(_creds);
    expect((result as LoginFailure).message, 'Credenciales inválidas');
  });

  test('429 usa el mensaje por defecto de límite', () async {
    final handler = _handler((_) async => http.Response('', 429));
    final result = await handler.login(_creds);
    expect((result as LoginFailure).message, contains('Demasiados intentos'));
  });

  test('5xx devuelve error inesperado', () async {
    final handler = _handler((_) async => http.Response('boom', 500));
    final result = await handler.login(_creds);
    expect((result as LoginFailure).message, 'Ocurrió un error inesperado');
  });

  test('un error de red devuelve fallo de conexión', () async {
    final handler = _handler((_) async => throw http.ClientException('sin red'));
    final result = await handler.login(_creds);
    expect(
      (result as LoginFailure).message,
      'No se pudo conectar con el servidor',
    );
  });
}