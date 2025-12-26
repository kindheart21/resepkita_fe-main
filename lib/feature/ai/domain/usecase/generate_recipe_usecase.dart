import 'package:resepkita_fe/feature/ai/domain/usecase/generate_recipe_params.dart';

import '../repositories/ai_recipe_repository.dart';
import '../entities/ai_recipe_entity.dart';

class GenerateRecipeUseCase {
  final AIRecipeRepository repository;

  GenerateRecipeUseCase(this.repository);

  Future<AIRecipeEntity> execute(GenerateRecipeParams params) async {
    if (params.prompt.trim().isEmpty) {
      throw Exception("Prompt tidak boleh kosong");
    }

    return await repository.generateRecipe(params.prompt);
  }
}
