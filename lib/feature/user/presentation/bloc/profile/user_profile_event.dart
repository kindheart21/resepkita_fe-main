import 'package:equatable/equatable.dart';
import 'package:resepkita_fe/feature/user/domain/entitas/user_profile_entity.dart';

abstract class UserProfileEvent extends Equatable {
  const UserProfileEvent();

  @override
  List<Object?> get props => [];
}

class FetchUserProfileEvent extends UserProfileEvent {
  final int id_user;

  const FetchUserProfileEvent(this.id_user);

  @override
  List<Object?> get props => [id_user];
}

class UpdateUserProfileEvent extends UserProfileEvent {
  final UserProfileEntity user;

  const UpdateUserProfileEvent(this.user);

  @override
  List<Object?> get props => [user];
}