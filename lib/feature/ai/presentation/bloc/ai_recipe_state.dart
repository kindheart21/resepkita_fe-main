import '../../domain/entities/ai_recipe_entity.dart';

abstract class AIRecipeState {}

class AIRecipeInitial extends AIRecipeState {}

class AIRecipeLoading extends AIRecipeState {}

class AIRecipeLoaded extends AIRecipeState {
  final AIRecipeEntity recipe;
  AIRecipeLoaded(this.recipe);
}

class AIRecipeError extends AIRecipeState {
  final String message;
  AIRecipeError(this.message);
}

class AIRecipePublishing extends AIRecipeState {}

class AIRecipePublished extends AIRecipeState {}

class AIRecipePublishError extends AIRecipeState {
  final String message;
  AIRecipePublishError(this.message);
}

class AIRecipeDraftSaving extends AIRecipeState {}

class AIRecipeDraftSaved extends AIRecipeState {}

class AIRecipeDraftError extends AIRecipeState {
  final String message;
  AIRecipeDraftError(this.message);
}

class AIRecipeDraftLoading extends AIRecipeState {}

class AIRecipeDraftLoaded extends AIRecipeState {
  final List<Map<String, dynamic>> drafts;
  AIRecipeDraftLoaded(this.drafts);
}

class AIRecipeDraftDeleted extends AIRecipeState {}

class AIRecipeDraftDetailLoaded extends AIRecipeState {
  final Map<String, dynamic> draft;
  AIRecipeDraftDetailLoaded(this.draft);
}
