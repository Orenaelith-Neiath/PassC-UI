import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../contract/register_credentials.dart';
import '../contract/register_handler.dart';
import '../contract/register_result.dart';

/// Construye el cuerpo JSON a partir de las credenciales.
typedef RegisterBodyBuilder = Map<String, Object?> Function(
    RegisterCredentials c,
    );

/// Envía el registro por POST a [url] y traduce la respuesta HTTP.
class HttpRegisterHandler implements RegisterHandler {
  HttpRegisterHandler(
      this.url, {
        http.Client? client,
        this.headers = const {},
        this.bodyBuilder = defaultBody,
        this.timeout = const Duration(seconds: 15),
        this.invalidDataMessage = 'Revisa los datos ingresados',
        this.emailTakenMessage = 'Ese correo ya está registrado',
        this.tooManyRequestsMessage = 'Demasiados intentos. Inténtalo más tarde',
        this.networkErrorMessage = 'No se pudo conectar con el servidor',
        this.unexpectedErrorMessage = 'Ocurrió un error inesperado',
      }) : _client = client ?? http.Client();

  final Uri url;
  final Map<String, String> headers;
  final RegisterBodyBuilder bodyBuilder;
  final Duration timeout;
  final String invalidDataMessage;
  final String emailTakenMessage;
  final String tooManyRequestsMessage;
  final String networkErrorMessage;
  final String unexpectedErrorMessage;
  final http.Client _client;

  static Map<String, Object?> defaultBody(RegisterCredentials c) =>
      {'email': c.email, 'password': c.password};

  @override
  Future<RegisterResult> register(RegisterCredentials credentials) async {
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
        return RegisterSuccess(_jsonObject(response) ?? const {});
      }
      if (status == 409) return RegisterFailure(emailTakenMessage);
      if (status == 429) {
        return RegisterFailure(_serverMessage(response) ?? tooManyRequestsMessage);
      }
      if (status == 400) {
        return RegisterFailure(_validationMessage(response) ?? invalidDataMessage);
      }
      if (status >= 400 && status < 500) {
        return RegisterFailure(_serverMessage(response) ?? invalidDataMessage);
      }
      return RegisterFailure(unexpectedErrorMessage);
    } on TimeoutException {
      return RegisterFailure(networkErrorMessage);
    } on http.ClientException {
      return RegisterFailure(networkErrorMessage);
    }
  }

  /// Libera el cliente HTTP interno.
  void close() => _client.close();

  Map<String, Object?>? _jsonObject(http.Response response) {
    try {
      final body = jsonDecode(
        utf8.decode(response.bodyBytes, allowMalformed: true),
      );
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

  /// 400 de validación: { issues: [{ field, message }] }.
  String? _validationMessage(http.Response response) {
    final issues = _jsonObject(response)?['issues'];
    if (issues is! List) return null;
    final texts = {
      for (final i in issues)
        if (i is Map && i['message'] is String) i['message'] as String,
    };
    return texts.isEmpty ? null : texts.join('. ');
  }
}