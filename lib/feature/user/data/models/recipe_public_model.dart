import 'package:resepkita_fe/feature/user/domain/entitas/recipe_public_entity.dart';


class RecipePublicModel {
  final int id;
  final String title;
  final String description;
  final String imageUrl;
  final String steps;
  final int categoryId;
  final String createdByUserName;
  final List<String> ingredients;
  final String status;
  final DateTime createdAt;

  RecipePublicModel({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.steps,
    required this.categoryId,
    required this.createdByUserName,
    required this.ingredients,
    required this.status,
    required this.createdAt,
  });

  factory RecipePublicModel.fromJson(Map<String, dynamic> json) {
    List<String> parsedIngredients = [];
    if (json['ingredients_list'] != null && json['ingredients_list'].toString().isNotEmpty) {
      parsedIngredients = json['ingredients_list'].toString().split('|||');
    }

    return RecipePublicModel(
      id: json['id_recipe'] is String ? int.parse(json['id_recipe']) : json['id_recipe'] as int,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['image_url'] ?? '',
      steps: json['steps'] ?? '',
      categoryId: json['category_id'] is String ? int.parse(json['category_id']) : json['category_id'] as int,
      createdByUserName: json['name'] ?? json['created_by_user_name'] ?? 'Anonim',
      ingredients: parsedIngredients,
      status: json['status'] ?? 'pending',
      createdAt: json['created_at'] != null 
          ? DateTime.parse(json['created_at']) 
          : DateTime.now(),
    );
  }

  RecipePublicEntity toEntity() {
    return RecipePublicEntity(
      id: id,
      title: title,
      description: description,
      imageUrl: imageUrl,
      steps: steps,
      categoryId: categoryId,
      createdByUserName: createdByUserName,
      ingredients: ingredients,
      status: status,
      createdAt: createdAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_recipe': id,
      'title': title,
      'description': description,
      'image_url': imageUrl,
      'steps': steps,
      'category_id': categoryId,
      'name': createdByUserName,
      'ingredients_list': ingredients.join('|||'),
      'status': status,
      'created_at': createdAt.toIso8601String(),
    };
  }
}






