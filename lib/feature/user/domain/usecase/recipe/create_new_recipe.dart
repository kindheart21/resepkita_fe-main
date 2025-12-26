import 'package:dartz/dartz.dart';
import 'package:resepkita_fe/feature/user/domain/entitas/recipe_creation_entity.dart';
import '../../../../../core/errors/failures.dart';
import '../../repositories/user_recipe_repository.dart';

class CreateNewRecipe {
  final UserRecipeRepository repository;

  CreateNewRecipe(this.repository);

  Future<Either<Failure, RecipeCreationEntity>> saveDraft(RecipeCreationEntity recipe) async {
    return await repository.saveDraft(recipe);
  }

  Future<Either<Failure, void>> publishRecipe(RecipeCreationEntity recipe) async {
    if (recipe.title.isEmpty) {
      return const Left(ValidationFailure("Judul resep tidak boleh kosong"));
    }
    return await repository.publishRecipe(recipe);
  }

  Future<Either<Failure, void>> deleteDraft(int localId) async {
    return await repository.deleteDraft(localId);
  }

  Future<Either<Failure, void>> call(RecipeCreationEntity recipe) async {
    return await publishRecipe(recipe);
  }
}