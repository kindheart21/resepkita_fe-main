
import 'package:resepkita_fe/feature/auth/domain/entitas/user_entity.dart';
import 'package:resepkita_fe/feature/auth/domain/repositories/auth_repository.dart';

class LoginUser {
  final AuthRepository repository;

  LoginUser(this.repository);

  Future<UserEntity> execute({
    required String usernameOrEmail,
    required String password,
  }) {
    return repository.login(
      usernameOrEmail: usernameOrEmail,
      password: password,
    );
  }
}
