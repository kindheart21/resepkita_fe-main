import 'dart:async';

import 'package:resepkita_fe/feature/auth/data/models/user_model.dart';


abstract class AuthRemoteDatasource {
  Future<UserModel> login({
    required String usernameOrEmail,
    required String password,
  });

  Future<UserModel> register({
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

class AuthRemoteDatasourceImpl implements AuthRemoteDatasource {
  @override
  Future<UserModel> login({
    required String usernameOrEmail,
    required String password,
  }) async {
   
    await Future.delayed(const Duration(seconds: 1));

    if (usernameOrEmail.isEmpty || password.isEmpty) {
      throw Exception('Username / Email dan Password wajib diisi');
    }

    if (usernameOrEmail != 'demo' || password != '123456') {
      throw Exception('Username / Password salah (simulasi)');
    }

    return const UserModel(
      id: '1',
      username: 'demo',
      email: 'demo@example.com',
    );
  }

  @override
  Future<UserModel> register({
    required String username,
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(seconds: 1));

    if (username.isEmpty || email.isEmpty || password.isEmpty) {
      throw Exception('Semua field wajib diisi');
    }

    return UserModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      username: username,
      email: email,
    );
  }

  @override
  Future<bool> resetPassword({required String email}) async {
    await Future.delayed(const Duration(seconds: 1));

    if (email.isEmpty) {
      throw Exception('Email wajib diisi');
    }

   
    return true;
  }

  @override
  Future<bool> verifyOtp({
    required String email,
    required String otp,
  }) async {
    await Future.delayed(const Duration(seconds: 1));

    if (otp != '123456') {
      throw Exception('Kode OTP salah (simulasi: pakai 123456)');
    }

    return true;
  }
}
