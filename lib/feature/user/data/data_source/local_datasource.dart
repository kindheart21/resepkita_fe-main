import '../models/recipe_creation_model.dart';

abstract class UserRecipeLocalDataSource {
  Future<RecipeCreationModel> saveDraft(RecipeCreationModel recipe);
  Future<List<RecipeCreationModel>> loadDrafts();
  Future<void> deleteDraft(int localId);
}