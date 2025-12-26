import '../repositories/ai_recipe_repository.dart';

class PublishRecipeUseCase {
  final AIRecipeRepository repository;

  PublishRecipeUseCase(this.repository);

  Future<void> call({
    required String title,
    required List<String> ingredients,
    required List<String> steps,
    required int userId,
  }) {
    return repository.publishRecipe(
      title: title,
      ingredients: ingredients,
      steps: steps,
      userId: userId,
    );
  }
}
