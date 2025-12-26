import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class CheckUsernameEvent extends AuthEvent {
  final String username;

  const CheckUsernameEvent(this.username);

  @override
  List<Object?> get props => [username];
}

class FindAccountEvent extends AuthEvent {
  final String query;

  const FindAccountEvent(this.query);

  @override
  List<Object?> get props => [query];
}

class ResetAuthFlagsEvent extends AuthEvent {
  const ResetAuthFlagsEvent();
}
