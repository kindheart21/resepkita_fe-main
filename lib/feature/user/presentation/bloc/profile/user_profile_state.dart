import 'package:equatable/equatable.dart';
import 'package:resepkita_fe/feature/user/domain/entitas/user_profile_entity.dart';

abstract class UserProfileState extends Equatable {
  @override
  List<Object?> get props => [];
}

class UserProfileInitial extends UserProfileState {}
class UserProfileLoading extends UserProfileState {}
class UserProfileLoaded extends UserProfileState {
  final UserProfileEntity user;
  UserProfileLoaded(this.user);
  @override
  List<Object?> get props => [user];
}
class UserProfileError extends UserProfileState {
  final String message;
  UserProfileError(this.message);
}