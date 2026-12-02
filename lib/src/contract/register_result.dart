/// Resultado de un intento de registro. El registro no inicia sesión:
/// quien use el formulario decide qué hacer después (ej. abrir el login).
sealed class RegisterResult {
  const RegisterResult();
}

final class RegisterSuccess extends RegisterResult {
  const RegisterSuccess([this.data = const <String, Object?>{}]);

  /// JSON de la respuesta del servidor (ej. uid, username).
  final Map<String, Object?> data;
}

final class RegisterFailure extends RegisterResult {
  const RegisterFailure(this.message);

  /// Texto que el formulario mostrará al usuario.
  final String message;
}