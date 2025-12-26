import 'package:equatable/equatable.dart';

abstract class RecipeCreationState extends Equatable {
  const RecipeCreationState();

  @override
  List<Object?> get props => [];
}

class RecipeCreationInitial extends RecipeCreationState {}

class RecipeCreationLoading extends RecipeCreationState {}

class RecipeCreationSuccess extends RecipeCreationState {
  final String message;
  const RecipeCreationSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

class RecipeCreationFailure extends RecipeCreationState {
  final String message;
  const RecipeCreationFailure(this.message);

  @override
  List<Object?> get props => [message];
} 