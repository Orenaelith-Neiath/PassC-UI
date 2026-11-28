/// Resultado de un intento de login. El formulario no interpreta tokens:
/// eso es asunto del frontend que lo usa.
sealed class LoginResult {
  const LoginResult();
}

final class LoginSuccess extends LoginResult {
  const LoginSuccess([this.data = const <String, Object?>{}]);

  /// JSON de la respuesta del servidor (ej. accessToken, user).
  final Map<String, Object?> data;
}

final class LoginFailure extends LoginResult {
  const LoginFailure(this.message);

  /// Texto que el formulario mostrará al usuario.
  final String message;
}