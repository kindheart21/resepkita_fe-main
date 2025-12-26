import 'package:dartz/dartz.dart';
import 'package:resepkita_fe/core/errors/failures.dart';
import 'package:resepkita_fe/feature/user/data/data_source/remote_datasource.dart';
import 'package:resepkita_fe/feature/user/domain/entitas/user_profile_entity.dart';

import 'package:resepkita_fe/feature/user/domain/repositories/user_profile_repository.dart';

class UserProfileRepositoryImpl implements UserProfileRepository {
  final AppRemoteDataSource remoteDataSource;

  UserProfileRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, UserProfileEntity>> getUserProfile(int userId) async {
    try {
      final result = await remoteDataSource.getUserProfile(userId);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateUserProfile(UserProfileEntity user) async {
    try {
      await remoteDataSource.updateUserProfile(user);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString().replaceAll("Exception: ", "")));
    }
  }
}