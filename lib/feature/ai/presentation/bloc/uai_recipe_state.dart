import 'package:equatable/equatable.dart';

enum BottomBarMode {
  input,
  photoAction,
}

class UaiRecipeState extends Equatable {
  final BottomBarMode bottomBarMode;
  final String recipeName;
  final String? imagePath;

  const UaiRecipeState({
    this.bottomBarMode = BottomBarMode.input,
    this.recipeName = '',
    this.imagePath,
  });

  UaiRecipeState copyWith({
    BottomBarMode? bottomBarMode,
    String? recipeName,
    String? imagePath,
  }) {
    return UaiRecipeState(
      bottomBarMode: bottomBarMode ?? this.bottomBarMode,
      recipeName: recipeName ?? this.recipeName,
      imagePath: imagePath ?? this.imagePath,
    );
  }

  @override
  List<Object?> get props => [bottomBarMode, recipeName, imagePath];
}
