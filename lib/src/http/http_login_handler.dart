import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../contract/login_credentials.dart';
import '../contract/login_handler.dart';
import '../contract/login_result.dart';

/// Construye el cuerpo JSON a partir de las credenciales.
typedef LoginBodyBuilder = Map<String, Object?> Function(LoginCredentials c);

/// Envía las credenciales por POST a [url] y traduce la respuesta HTTP.
class HttpLoginHandler implements LoginHandler {
  HttpLoginHandler(
      this.url, {
        http.Client? client,
        this.headers = const {},
        this.bodyBuilder = defaultBody,
        this.timeout = const Duration(seconds: 15),
        this.invalidCredentialsMessage = 'Credenciales inválidas',
        this.tooManyRequestsMessage = 'Demasiados intentos. Inténtalo más tarde',
        this.networkErrorMessage = 'No se pudo conectar con el servidor',
        this.unexpectedErrorMessage = 'Ocurrió un error inesperado',
      }) : _client = client ?? http.Client();

  final Uri url;

  /// Cabeceras extra (ej. `x-token-delivery: body` en clientes nativos).
  final Map<String, String> headers;
  final LoginBodyBuilder bodyBuilder;
  final Duration timeout;
  final String invalidCredentialsMessage;
  final String tooManyRequestsMessage;
  final String networkErrorMessage;
  final String unexpectedErrorMessage;
  final http.Client _client;

  static Map<String, Object?> defaultBody(LoginCredentials c) =>
      {'email': c.email, 'password': c.password};

  @override
  Future<LoginResult> login(LoginCredentials credentials) async {
    try {
      final response = await _client
          .post(
        url,
        headers: {'Content-Type': 'application/json', ...headers},
        body: jsonEncode(bodyBuilder(credentials)),
      )
          .timeout(timeout);

      final status = response.statusCode;
      if (status >= 200 && status < 300) {
        return LoginSuccess(_jsonObject(response) ?? const <String, Object?>{});
      }
      if (status == 429) {
        return LoginFailure(_serverMessage(response) ?? tooManyRequestsMessage);
      }
      if (status >= 400 && status < 500) {
        return LoginFailure(_serverMessage(response) ?? invalidCredentialsMessage);
      }
      return LoginFailure(unexpectedErrorMessage);
    } on TimeoutException {
      return LoginFailure(networkErrorMessage);
    } on http.ClientException {
      return LoginFailure(networkErrorMessage);
    }
  }

  /// Libera el cliente HTTP interno.
  void close() => _client.close();

  Map<String, Object?>? _jsonObject(http.Response response) {
    try {
      final body = jsonDecode(utf8.decode(response.bodyBytes, allowMalformed: true));
      if (body is Map<String, dynamic>) return body;
    } on FormatException {
      // No es JSON: se ignora.
    }
    return null;
  }

  String? _serverMessage(http.Response response) {
    final message = _jsonObject(response)?['error'];
    if (message is String && message.trim().isNotEmpty) return message.trim();
    return null;
  }
}