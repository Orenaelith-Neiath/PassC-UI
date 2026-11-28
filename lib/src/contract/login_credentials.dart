/// Datos que el formulario captura. No sabe adónde se envían.
class LoginCredentials {
  const LoginCredentials({required this.email, required this.password});

  final String email;
  final String password;

  /// Nunca expone la contraseña en logs.
  @override
  String toString() => 'LoginCredentials(email: $email, password: ***)';
}