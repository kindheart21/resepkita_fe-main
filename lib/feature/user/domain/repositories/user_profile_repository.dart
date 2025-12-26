import 'package:dartz/dartz.dart';
import 'package:resepkita_fe/core/errors/failures.dart';
import 'package:resepkita_fe/feature/user/domain/entitas/user_profile_entity.dart';


abstract class UserProfileRepository {
  Future<Either<Failure, UserProfileEntity>> getUserProfile(int userId);
  Future<Either<Failure, void>> updateUserProfile(UserProfileEntity user);
}