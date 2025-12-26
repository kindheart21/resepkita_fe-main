import 'package:equatable/equatable.dart';
import 'package:resepkita_fe/feature/user/domain/entitas/recipe_creation_entity.dart';

abstract class RecipeCreationEvent extends Equatable {
  const RecipeCreationEvent();

  @override
  List<Object?> get props => [];
}

class PublishRecipeEvent extends RecipeCreationEvent {
  final RecipeCreationEntity recipe;

  const PublishRecipeEvent({required this.recipe});

  @override
  List<Object?> get props => [recipe];
}

class SaveDraftEvent extends RecipeCreationEvent {
  final RecipeCreationEntity recipe;

  const SaveDraftEvent({required this.recipe});

  @override
  List<Object?> get props => [recipe];
}

class DeleteDraftEvent extends RecipeCreationEvent {
  final int localId;

  const DeleteDraftEvent({required this.localId});

  @override
  List<Object?> get props => [localId];
}