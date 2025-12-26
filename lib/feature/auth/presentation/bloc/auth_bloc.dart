import 'package:flutter_bloc/flutter_bloc.dart';

import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthState.initial()) {
    on<CheckUsernameEvent>(_onCheckUsername);
    on<FindAccountEvent>(_onFindAccount);
    on<ResetAuthFlagsEvent>(_onResetFlags);
  }

  Future<void> _onCheckUsername(
    CheckUsernameEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, usernameTaken: false));

  
    await Future.delayed(const Duration(milliseconds: 400));

    final taken = event.username.toLowerCase() == 'username';

    emit(state.copyWith(
      isLoading: false,
      usernameTaken: taken,
    ));
  }

  Future<void> _onFindAccount(
    FindAccountEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));

   
    await Future.delayed(const Duration(milliseconds: 400));

    final found = event.query.isNotEmpty && event.query != 'notfound';

    emit(state.copyWith(
      isLoading: false,
      accountFound: found,
    ));
  }

  void _onResetFlags(
    ResetAuthFlagsEvent event,
    Emitter<AuthState> emit,
  ) {
    emit(state.copyWith(
      usernameTaken: false,
      accountFound: true,
    ));
  }
}
