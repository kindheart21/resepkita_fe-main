abstract class AIRecipeEvent {}

class GenerateRecipeEvent extends AIRecipeEvent {
  final String prompt;

  GenerateRecipeEvent(this.prompt);
}

class PublishRecipeEvent extends AIRecipeEvent {
  final String title;
  final List<String> ingredients;
  final List<String> steps;
  final int userId;

  PublishRecipeEvent({
    required this.title,
    required this.ingredients,
    required this.steps,
    required this.userId,
  });
}

class SaveDraftRecipeEvent extends AIRecipeEvent {
  final String title;
  final List<String> ingredients;
  final List<String> steps;

  SaveDraftRecipeEvent({
    required this.title,
    required this.ingredients,
    required this.steps,
  });
}

class LoadDraftsEvent extends AIRecipeEvent {}

class DeleteDraftEvent extends AIRecipeEvent {
  final int draftId;
  DeleteDraftEvent(this.draftId);
}

class LoadDraftDetailEvent extends AIRecipeEvent {
  final Map<String, dynamic> draft;
  LoadDraftDetailEvent(this.draft);
}
