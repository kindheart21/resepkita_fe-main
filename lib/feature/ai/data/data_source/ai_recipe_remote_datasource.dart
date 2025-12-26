import 'package:resepkita_fe/feature/ai/domain/entity/ai_recipe_entity.dart';

abstract class AIRecipeRemoteDataSource {
  Future<AIRecipeEntity> generateRecipe(String prompt);

  Future<void> publishRecipe({
    required String title,
    required List<String> ingredients,
    required List<String> steps,
    required int userId,
  });
}

class AIRecipeRemoteDataSourceImpl implements AIRecipeRemoteDataSource {
  @override
  Future<AIRecipeEntity> generateRecipe(String prompt) async {
    await Future.delayed(const Duration(seconds: 2));

    return AIRecipeEntity(
      title: "Resep dari AI",
      ingredients: ["Ayam", "Kecap", "Bawang"],
      steps: ["Masak ayam", "Tambahkan kecap"],
    );
  }

  @override
  Future<void> publishRecipe({
    required String title,
    required List<String> ingredients,
    required List<String> steps,
    required int userId,
  }) async {}
}