import 'login_credentials.dart';
import 'login_result.dart';

/// Lo único que el formulario necesita del exterior.
abstract interface class LoginHandler {
  Future<LoginResult> login(LoginCredentials credentials);
}