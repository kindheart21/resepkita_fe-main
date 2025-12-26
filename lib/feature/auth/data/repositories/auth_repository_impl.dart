

import 'package:resepkita_fe/feature/auth/data/data_source/auth_remote_datasource.dart';
import 'package:resepkita_fe/feature/auth/domain/entitas/user_entity.dart';
import 'package:resepkita_fe/feature/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource remoteDatasource;

  AuthRepositoryImpl({required this.remoteDatasource});

  @override
  Future<UserEntity> login({
    required String usernameOrEmail,
    required String password,
  }) {
    return remoteDatasource.login(
      usernameOrEmail: usernameOrEmail,
      password: password,
    );
  }

  @override
  Future<UserEntity> register({
    required String username,
    required String email,
    required String password,
  }) {
    return remoteDatasource.register(
      username: username,
      email: email,
      password: password,
    );
  }

  @override
  Future<bool> resetPassword({required String email}) {
    return remoteDatasource.resetPassword(email: email);
  }

  @override
  Future<bool> verifyOtp({
    required String email,
    required String otp,
  }) {
    return remoteDatasource.verifyOtp(email: email, otp: otp);
  }
}
