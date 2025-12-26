import 'package:equatable/equatable.dart';

abstract class UaiRecipeEvent extends Equatable {
  const UaiRecipeEvent();

  @override
  List<Object?> get props => [];
}

class RecipeNameChanged extends UaiRecipeEvent {
  final String name;
  const RecipeNameChanged(this.name);

  @override
  List<Object?> get props => [name];
}

class ShowPhotoActionBar extends UaiRecipeEvent {
  const ShowPhotoActionBar();
}

class ShowInputBar extends UaiRecipeEvent {
  const ShowInputBar();
}

class ImagePicked extends UaiRecipeEvent {
  final String imagePath;
  const ImagePicked(this.imagePath);

  @override
  List<Object?> get props => [imagePath];
}
