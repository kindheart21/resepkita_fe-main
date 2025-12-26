import 'package:dartz/dartz.dart';
import 'package:resepkita_fe/core/errors/failures.dart';
import 'package:resepkita_fe/feature/user/domain/entitas/user_profile_entity.dart';
import 'package:resepkita_fe/feature/user/domain/repositories/user_profile_repository.dart';
import 'package:resepkita_fe/feature/user/domain/usecase/profile/usecase.dart';

class GetUserProfileUseCase implements UseCase<UserProfileEntity, int> {
  final UserProfileRepository repository;
  GetUserProfileUseCase(this.repository);

  @override
  Future<Either<Failure, UserProfileEntity>> call(int userId) async {
    return await repository.getUserProfile(userId);
  }
}