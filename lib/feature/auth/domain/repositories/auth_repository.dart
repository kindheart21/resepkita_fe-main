import 'package:resepkita_fe/feature/auth/domain/entitas/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity> login({
    required String usernameOrEmail,
    required String password,
  });

  Future<UserEntity> register({
    required String username,
    required String email,
    required String password,
  });

  Future<bool> resetPassword({
    required String email,
  });

  Future<bool> verifyOtp({
    required String email,
    required String otp,
  });
}
