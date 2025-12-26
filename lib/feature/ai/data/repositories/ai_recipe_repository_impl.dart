import 'package:resepkita_fe/feature/ai/data/data_source/ai_recipe_local_datasource.dart';
import '../../domain/entities/ai_recipe_entity.dart';
import '../../domain/repositories/ai_recipe_repository.dart';
import '../data_source/ai_recipe_remote_datasource.dart';

class AIRecipeRepositoryImpl implements AIRecipeRepository {
  final AIRecipeRemoteDataSource remoteDataSource;
  final AIRecipeLocalDataSource localDataSource;

  AIRecipeRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<AIRecipeEntity> generateRecipe(String prompt) async {
    final result = await remoteDataSource.generateRecipe(prompt);
    return result;
  }

  @override
  Future<void> publishRecipe({
    required String title,
    required List<String> ingredients,
    required List<String> steps,
    required int userId,
  }) {
    return remoteDataSource.publishRecipe(
      title: title,
      ingredients: ingredients,
      steps: steps,
      userId: userId,
    );
  }

  @override
  Future<void> saveDraftRecipe({
    required String title,
    required List<String> ingredients,
    required List<String> steps,
  }) {
    return localDataSource.saveDraft(
      title: title,
      ingredients: ingredients,
      steps: steps,
    );
  }

  @override
  Future<void> deleteDraft(int id) {
    return localDataSource.deleteDraft(id);
  }

  @override
  Future<List<Map<String, dynamic>>> getDrafts() {
    return localDataSource.getDrafts();
  }
}