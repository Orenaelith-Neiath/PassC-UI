import 'register_credentials.dart';
import 'register_result.dart';

/// Lo único que el formulario de registro necesita del exterior.
abstract interface class RegisterHandler {
  Future<RegisterResult> register(RegisterCredentials credentials);
}