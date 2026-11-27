/// Datos que el formulario captura. No sabe adónde se envían.
class LoginCredentials {
  const LoginCredentials({required this.identifier, required this.password});

  /// Correo o username; el backend decide cómo interpretarlo.
  final String identifier;
  final String password;

  /// Nunca expone la contraseña en logs.
  @override
  String toString() => 'LoginCredentials(identifier: $identifier, password: ***)';
}