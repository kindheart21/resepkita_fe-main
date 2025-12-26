import '../repositories/ai_recipe_repository.dart';

class GetDraftsUseCase {
  final AIRecipeRepository repository;
  GetDraftsUseCase(this.repository);

  Future<List<Map<String, dynamic>>> execute() {
    return repository.getDrafts();
  }
}
