/// Datos que el formulario de registro captura. No sabe adónde se envían.
class RegisterCredentials {
  const RegisterCredentials({required this.email, required this.password});

  final String email;
  final String password;

  /// Nunca expone la contraseña en logs.
  @override
  String toString() => 'RegisterCredentials(email: $email, password: ***)';
}