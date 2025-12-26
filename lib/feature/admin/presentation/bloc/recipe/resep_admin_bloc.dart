
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usecase/recipe/load_admin_add_resep.dart';
import '../../../domain/usecase/recipe/load_admin_delete_resep.dart';
import '../../../domain/usecase/recipe/load_admin_get_all_resep.dart';
import '../../../domain/usecase/recipe/update_admin_update_resep.dart';

import 'resep_admin_event.dart';
import 'resep_admin_state.dart';


class ResepBloc extends Bloc<ResepEvent,ResepState>{
  final GetAllResep getAllResep;
  final AddResep addResep;
  final UpdateResep updateResep;
  final DeleteResep deleteResep;

  ResepBloc({
    required this.getAllResep,
    required this.addResep,
    required this.updateResep,
    required this.deleteResep,
  }):super(ResepInit()){
    on<LoadResepEvent>((event, emit) {
      emit(ResepLoaded(getAllResep()));

    });
    on<AddResepEvent>((event, emit) {
      addResep(event.resep);
      emit(ResepLoaded(getAllResep()));

    });
    on<UpdateResepEvent>((event, emit) {
      updateResep(event.namaResep, event.resep);
      emit(ResepLoaded(getAllResep()));

    });
    on<DeleteResepEvent>((event, emit) {
      deleteResep(event.namaResep);
      emit(ResepLoaded(getAllResep()));

    });
  }
}