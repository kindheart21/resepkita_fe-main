import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resepkita_fe/feature/user/domain/repositories/user_profile_repository.dart';
import 'user_profile_event.dart';
import 'user_profile_state.dart';

class UserProfileBloc extends Bloc<UserProfileEvent, UserProfileState> {
  final UserProfileRepository repository;

  UserProfileBloc({required this.repository}) : super(UserProfileInitial()) {
    
    on<FetchUserProfileEvent>((event, emit) async {
      emit(UserProfileLoading());
      final result = await repository.getUserProfile(event.id_user);
      result.fold(
        (failure) => emit(UserProfileError(failure.message)),
        (user) => emit(UserProfileLoaded(user)),
      );
    });

   on<UpdateUserProfileEvent>((event, emit) async {
  emit(UserProfileLoading()); 

  final result = await repository.updateUserProfile(event.user);
  
  await result.fold(
    (failure) async => emit(UserProfileError(failure.message)),
    (_) async {
      final updatedData = await repository.getUserProfile(event.user.id_user);
      updatedData.fold(
        (failure) => emit(UserProfileError("Update sukses, tapi gagal memuat ulang data")),
        (user) => emit(UserProfileLoaded(user)),
          );
        },
      );
    });
  }
}