import 'package:dartz/dartz.dart';
import 'package:resepkita_fe/core/errors/failures.dart';
import 'package:resepkita_fe/feature/user/data/data_source/remote_datasource.dart';
import 'package:resepkita_fe/feature/user/domain/entitas/recipe_creation_entity.dart';
import 'package:resepkita_fe/feature/user/domain/entitas/recipe_public_entity.dart';
import 'package:resepkita_fe/feature/user/domain/repositories/user_recipe_repository.dart';
import 'package:resepkita_fe/feature/user/data/data_source/local_datasource.dart';
import 'package:resepkita_fe/feature/user/data/models/recipe_creation_model.dart';

class UserRecipeRepositoryImpl implements UserRecipeRepository {
  final AppRemoteDataSource remoteDataSource;
  final UserRecipeLocalDataSource localDataSource;

  UserRecipeRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, void>> publishRecipe(RecipeCreationEntity recipe) async {
    try {
      await remoteDataSource.publishRecipe(recipe);

      if (recipe.localId != null) {
        await localDataSource.deleteDraft(recipe.localId!);
      }

      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<RecipePublicEntity>>> loadHomeRecipes() async {
    try {
      final models = await remoteDataSource.fetchHomeRecipes();

      final entities = models.map((model) => model.toEntity()).toList();

      return Right(entities);
    } catch (e) {
      return Left(ServerFailure("Gagal memuat resep: ${e.toString()}"));
    }
  }

  @override
  Future<Either<Failure, RecipeCreationEntity>> saveDraft(RecipeCreationEntity recipe) async {
    try {
      final model = RecipeCreationModel.fromEntity(recipe);
      
      final savedModel = await localDataSource.saveDraft(model);

      return Right(savedModel);
    } catch (e) {
      return const Left(CacheFailure("Gagal menyimpan draf ke penyimpanan lokal."));
    }
  }


  @override
  Future<Either<Failure, List<RecipeCreationEntity>>> loadDrafts() async {
    try {
      final models = await localDataSource.loadDrafts();
      return Right(models);
    } catch (e) {
      return const Left(CacheFailure("Gagal memuat draf."));
    }
  }

  @override
  Future<Either<Failure, void>> deleteDraft(int localId) async {
    try {
      await localDataSource.deleteDraft(localId);
      return const Right(null);
    } catch (e) {
      return const Left(CacheFailure("Gagal menghapus draf."));
    }
  }

  @override
  Future<Either<Failure, List<RecipePublicEntity>>> searchRecipes(String query) async => throw UnimplementedError();

  @override
  Future<Either<Failure, RecipePublicEntity>> getRecipeDetails(int recipeId) async {
    try {
      final model = await remoteDataSource.fetchRecipeDetails(recipeId);
      return Right(model.toEntity());
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<RecipePublicEntity>>> loadUserCollection(String collectionType) async => throw UnimplementedError();

  @override
  Future<Either<Failure, void>> saveRecipeToCollection(int recipeId) async => throw UnimplementedError();
}