import 'dart:convert';
import 'package:resepkita_fe/feature/user/domain/entitas/recipe_creation_entity.dart';

class RecipeCreationModel extends RecipeCreationEntity {
  const RecipeCreationModel({
    super.localId,
    required super.title,
    required super.description,
    super.imagePath,
    required super.ingredients,
    required super.steps,
    required super.servingSize,
    required super.userId,
  });

  factory RecipeCreationModel.fromEntity(RecipeCreationEntity entity) {
    return RecipeCreationModel(
      localId: entity.localId,
      title: entity.title,
      description: entity.description,
      imagePath: entity.imagePath,
      ingredients: entity.ingredients,
      steps: entity.steps,
      servingSize: entity.servingSize,
      userId: entity.userId,
    );
  }

  factory RecipeCreationModel.fromMap(Map<String, dynamic> map) {
    return RecipeCreationModel(
      localId: map['id_local'] as int,
      title: map['title'] as String,
      description: map['description'] as String,
      ingredients: (json.decode(map['ingredients'] as String) as List).cast<String>(),
      steps: map['steps'] as String,
      servingSize: map['servingSize'] as int,
      userId: map['id_user'] as int,
      imagePath: map['image_path'] as String?,
    );
  }
}