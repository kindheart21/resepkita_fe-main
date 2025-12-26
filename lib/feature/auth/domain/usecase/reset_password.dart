
import 'package:resepkita_fe/feature/auth/domain/repositories/auth_repository.dart';

class ResetPassword {
  final AuthRepository repository;

  ResetPassword(this.repository);

  Future<bool> execute({
    required String email,
  }) {
    return repository.resetPassword(email: email);
  }
}
