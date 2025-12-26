import 'package:dartz/dartz.dart';
import 'package:resepkita_fe/core/errors/failures.dart';
import 'package:resepkita_fe/feature/user/domain/entitas/recipe_creation_entity.dart';
import 'package:resepkita_fe/feature/user/domain/entitas/recipe_public_entity.dart';


abstract class UserRecipeRepository {
  Future<Either<Failure, void>> publishRecipe(RecipeCreationEntity recipe);
  Future<Either<Failure, RecipeCreationEntity>> saveDraft(RecipeCreationEntity recipe);
  Future<Either<Failure, List<RecipeCreationEntity>>> loadDrafts();
  Future<Either<Failure, void>> deleteDraft(int localId);
  Future<Either<Failure, List<RecipePublicEntity>>> loadHomeRecipes();
  Future<Either<Failure, List<RecipePublicEntity>>> searchRecipes(String query);
  Future<Either<Failure, RecipePublicEntity>> getRecipeDetails(int recipeId);
  Future<Either<Failure, List<RecipePublicEntity>>> loadUserCollection(String collectionType);
  Future<Either<Failure, void>> saveRecipeToCollection(int recipeId);
}