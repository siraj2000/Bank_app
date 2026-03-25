import '../providers/auth_provider.dart';

class AuthController {
  final AuthProvider provider;

  AuthController({required this.provider});

  void login(String email, String password) {
    provider.login(email: email);
  }

  void logout() {
    provider.logout();
  }
}
