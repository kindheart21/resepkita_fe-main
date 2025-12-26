import 'package:equatable/equatable.dart';

class RecipePublicEntity extends Equatable {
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

  const RecipePublicEntity({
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

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        imageUrl,
        steps,
        categoryId,
        createdByUserName,
        ingredients,
        status,
        createdAt,
      ];
}