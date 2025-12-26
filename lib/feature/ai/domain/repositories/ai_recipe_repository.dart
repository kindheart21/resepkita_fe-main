import '../entities/ai_recipe_entity.dart';

abstract class AIRecipeRepository {
  Future<AIRecipeEntity> generateRecipe(String prompt);
  Future<List<Map<String, dynamic>>> getDrafts();
  Future<void> deleteDraft(int id);

  Future<void> publishRecipe({
    required String title,
    required List<String> ingredients,
    required List<String> steps,
    required int userId,
  });

  Future<void> saveDraftRecipe({
    required String title,
    required List<String> ingredients,
    required List<String> steps,
  });
}
