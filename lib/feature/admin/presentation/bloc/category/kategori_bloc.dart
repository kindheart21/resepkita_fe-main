import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecase/category/add_kategori.dart';
import '../../../domain/usecase/category/delete_kategori.dart';
import '../../../domain/usecase/category/get_all_kategori.dart';
import '../../../domain/usecase/category/update_kategori.dart';


import 'kategori_event.dart';
import 'kategori_state.dart';

class KategoriBloc extends Bloc<KategoriEvent, KategoriState> {
  final GetAllKategori getAllKategori;
  final AddKategori addKategori;
  final UpdateKategori updateKategori;
  final DeleteKategori deleteKategori;

  KategoriBloc({
    required this.getAllKategori,
    required this.addKategori,
    required this.updateKategori,
    required this.deleteKategori,
  }) : super(KategoriInitial()) {
    on<LoadKategoriEvent>(_onLoadKategori);
    on<AddKategoriEvent>(_onAddKategori);
    on<UpdateKategoriEvent>(_onUpdateKategori);
    on<DeleteKategoriEvent>(_onDeleteKategori);
  }

  Future<void> _onLoadKategori(
    LoadKategoriEvent event,
    Emitter<KategoriState> emit,
  ) async {
    emit(KategoriLoading());
    try {
      final kategoriList = await getAllKategori();
      emit(KategoriLoaded(kategoriList));
    } catch (e) {
      emit(KategoriError('Gagal memuat data kategori: $e'));
    }
  }

  Future<void> _onAddKategori(
    AddKategoriEvent event,
    Emitter<KategoriState> emit,
  ) async {
    try {
      await addKategori(event.kategori);
      emit(KategoriOperationSuccess('Kategori berhasil ditambahkan'));
      add(LoadKategoriEvent());
    } catch (e) {
      emit(KategoriError('Gagal menambahkan kategori: $e'));
    }
  }

  Future<void> _onUpdateKategori(
    UpdateKategoriEvent event,
    Emitter<KategoriState> emit,
  ) async {
    try {
      await updateKategori(event.kategori);
      emit(KategoriOperationSuccess('Kategori berhasil diperbarui'));
      add(LoadKategoriEvent());
    } catch (e) {
      emit(KategoriError('Gagal memperbarui kategori: $e'));
    }
  }

  Future<void> _onDeleteKategori(
    DeleteKategoriEvent event,
    Emitter<KategoriState> emit,
  ) async {
    try {
      await deleteKategori(event.id);
      emit(KategoriOperationSuccess('Kategori berhasil dihapus'));
      add(LoadKategoriEvent());
    } catch (e) {
      emit(KategoriError('Gagal menghapus kategori: $e'));
    }
  }
}