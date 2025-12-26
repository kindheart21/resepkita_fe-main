import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resepkita_fe/feature/ai/domain/usecase/delete_drafts_usecase.dart';
import 'package:resepkita_fe/feature/ai/domain/usecase/generate_recipe_params.dart';
import 'package:resepkita_fe/feature/ai/domain/usecase/get_drafts_usecase.dart';
import '../../domain/usecase/generate_recipe_usecase.dart';
import '../../domain/usecase/publish_recipe_usecase.dart';
import 'ai_recipe_event.dart';
import 'ai_recipe_state.dart';
import '../../domain/usecase/save_draft_recipe_usecase.dart';

class AIRecipeBloc extends Bloc<AIRecipeEvent, AIRecipeState> {
  final GenerateRecipeUseCase generateRecipeUseCase;
  final PublishRecipeUseCase publishRecipeUseCase;
  final SaveDraftRecipeUseCase saveDraftRecipeUseCase;
  final GetDraftsUseCase getDraftsUseCase;
  final DeleteDraftUseCase deleteDraftUseCase;

  AIRecipeBloc({
    required this.generateRecipeUseCase,
    required this.publishRecipeUseCase,
    required this.saveDraftRecipeUseCase,
    required this.getDraftsUseCase,
    required this.deleteDraftUseCase,
  }) : super(AIRecipeInitial()) {
    on<GenerateRecipeEvent>((event, emit) async {
      emit(AIRecipeLoading());

      try {
        final recipe = await generateRecipeUseCase.execute(
          GenerateRecipeParams(prompt: event.prompt),
        );
        emit(AIRecipeLoaded(recipe));
      } catch (e) {
        emit(AIRecipeError("Gagal menghasilkan resep"));
      }
    });

    on<PublishRecipeEvent>((event, emit) async {
      emit(AIRecipePublishing());

      try {
        await publishRecipeUseCase(
          title: event.title,
          ingredients: event.ingredients,
          steps: event.steps,
          userId: event.userId,
        );

        emit(AIRecipePublished());
      } catch (e) {
        emit(AIRecipePublishError("Gagal mempublikasikan resep"));
      }
    });

    on<SaveDraftRecipeEvent>((event, emit) async {
      emit(AIRecipeDraftSaving());

      try {
        await saveDraftRecipeUseCase.execute(
          title: event.title,
          ingredients: event.ingredients,
          steps: event.steps,
        );
        emit(AIRecipeDraftSaved());
      } catch (e) {
        emit(AIRecipeDraftError("Gagal menyimpan draft"));
      }
    });

    on<LoadDraftsEvent>((event, emit) async {
      emit(AIRecipeDraftLoading());
      final drafts = await getDraftsUseCase.execute();
      emit(AIRecipeDraftLoaded(drafts));
    });

    on<DeleteDraftEvent>((event, emit) async {
      await deleteDraftUseCase.execute(event.draftId);
      add(LoadDraftsEvent());
    });

    on<LoadDraftDetailEvent>((event, emit) {
      emit(AIRecipeDraftDetailLoaded(event.draft));
    });
  }
}
