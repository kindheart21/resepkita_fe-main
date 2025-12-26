import '../repositories/ai_recipe_repository.dart';

class SaveDraftRecipeUseCase {
  final AIRecipeRepository repository;

  SaveDraftRecipeUseCase(this.repository);

  Future<void> execute({
    required String title,
    required List<String> ingredients,
    required List<String> steps,
  }) {
    return repository.saveDraftRecipe(
      title: title,
      ingredients: ingredients,
      steps: steps,
    );
  }
}
