import '../../domain/entities/uai_recipe.dart';

abstract class UaiRecipeRepository {
  Future<void> saveDraft(UaiRecipe draft);
  Future<UaiRecipe?> loadDraft();
  Future<void> clearDraft();
}
