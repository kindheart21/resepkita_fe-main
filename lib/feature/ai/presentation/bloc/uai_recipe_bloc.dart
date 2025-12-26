import 'package:flutter_bloc/flutter_bloc.dart';
import '../../presentation/bloc/uai_recipe_event.dart';
import '../../presentation/bloc/uai_recipe_state.dart';

class UaiRecipeBloc extends Bloc<UaiRecipeEvent, UaiRecipeState> {
  UaiRecipeBloc() : super(const UaiRecipeState()) {
    on<RecipeNameChanged>(_onRecipeNameChanged);
    on<ShowPhotoActionBar>(_onShowPhotoActionBar);
    on<ShowInputBar>(_onShowInputBar);
    on<ImagePicked>(_onImagePicked);
  }

  void _onRecipeNameChanged(
    RecipeNameChanged event,
    Emitter<UaiRecipeState> emit,
  ) {
    emit(state.copyWith(recipeName: event.name));
  }

  void _onShowPhotoActionBar(
    ShowPhotoActionBar event,
    Emitter<UaiRecipeState> emit,
  ) {
    emit(state.copyWith(bottomBarMode: BottomBarMode.photoAction));
  }

  void _onShowInputBar(
    ShowInputBar event,
    Emitter<UaiRecipeState> emit,
  ) {
    emit(state.copyWith(bottomBarMode: BottomBarMode.input));
  }

  void _onImagePicked(
    ImagePicked event,
    Emitter<UaiRecipeState> emit,
  ) {
    emit(
      state.copyWith(
        imagePath: event.imagePath,
        bottomBarMode: BottomBarMode.input,
      ),
    );
  }
}
