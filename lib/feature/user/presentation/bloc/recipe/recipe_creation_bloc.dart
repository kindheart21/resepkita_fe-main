import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resepkita_fe/feature/user/domain/usecase/recipe/create_new_recipe.dart';
import 'recipe_creation_event.dart';
import 'recipe_creation_state.dart';

class RecipeCreationBloc extends Bloc<RecipeCreationEvent, RecipeCreationState> {
  final CreateNewRecipe createNewRecipe;

  RecipeCreationBloc({required this.createNewRecipe}) : super(RecipeCreationInitial()) {
    
    on<PublishRecipeEvent>((event, emit) async {
      emit(RecipeCreationLoading());
      
      final result = await createNewRecipe.publishRecipe(event.recipe);
      
      result.fold(
        (failure) => emit(RecipeCreationFailure(failure.message)),
        (_) => emit(const RecipeCreationSuccess("Resep berhasil diterbitkan ke publik!")),
      );
    });

    on<SaveDraftEvent>((event, emit) async {
      emit(RecipeCreationLoading());
      
      final result = await createNewRecipe.saveDraft(event.recipe);
      
      result.fold(
        (failure) => emit(RecipeCreationFailure(failure.message)),
        (savedRecipe) => emit(const RecipeCreationSuccess("Draf resep berhasil disimpan!")),
      );
    });

    on<DeleteDraftEvent>((event, emit) async {
      final result = await createNewRecipe.deleteDraft(event.localId);
      
      result.fold(
        (failure) => emit(RecipeCreationFailure(failure.message)),
        (_) => emit(const RecipeCreationSuccess("Draf berhasil dihapus.")),
      );
    });
  }
}