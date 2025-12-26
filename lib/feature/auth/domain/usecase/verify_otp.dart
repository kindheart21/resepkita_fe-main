import 'package:resepkita_fe/feature/auth/domain/repositories/auth_repository.dart';

class VerifyOtp {
  final AuthRepository repository;

  VerifyOtp(this.repository);

  Future<bool> execute({
    required String email,
    required String otp,
  }) {
    return repository.verifyOtp(
      email: email,
      otp: otp,
    );
  }
}
