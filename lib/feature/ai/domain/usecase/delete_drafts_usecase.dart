import '../repositories/ai_recipe_repository.dart';

class DeleteDraftUseCase {
  final AIRecipeRepository repository;
  DeleteDraftUseCase(this.repository);

  Future<void> execute(int id) {
    return repository.deleteDraft(id);
  }
}
