import 'package:equatable/equatable.dart';

class AuthState extends Equatable {
  final bool isLoading;
  final bool usernameTaken;
  final bool accountFound;

  const AuthState({
    this.isLoading = false,
    this.usernameTaken = false,
    this.accountFound = true,
  });

  AuthState copyWith({
    bool? isLoading,
    bool? usernameTaken,
    bool? accountFound,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      usernameTaken: usernameTaken ?? this.usernameTaken,
      accountFound: accountFound ?? this.accountFound,
    );
  }

  factory AuthState.initial() => const AuthState();

  @override
  List<Object?> get props => [isLoading, usernameTaken, accountFound];
}
