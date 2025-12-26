import 'package:equatable/equatable.dart';

class RecipeCreationEntity extends Equatable {
  final int? localId;
  final String title;
  final String description;
  final String? imagePath;
  final List<String> ingredients;
  final String steps;
  final int servingSize;
  final int userId;

  const RecipeCreationEntity({
    this.localId,
    required this.title,
    required this.description,
    this.imagePath,
    required this.ingredients,
    required this.steps,
    required this.servingSize,
    required this.userId,
  });

  @override
  List<Object?> get props => [localId, title, description, imagePath, ingredients, steps, servingSize, userId];
}