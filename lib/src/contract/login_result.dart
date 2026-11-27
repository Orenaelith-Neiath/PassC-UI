/// Resultado de un intento de login. El formulario no maneja tokens:
/// eso es asunto del frontend que lo usa.
sealed class LoginResult {
  const LoginResult();
}

final class LoginSuccess extends LoginResult {
  const LoginSuccess();
}

final class LoginFailure extends LoginResult {
  const LoginFailure(this.message);

  /// Texto que el formulario mostrará al usuario.
  final String message;
}