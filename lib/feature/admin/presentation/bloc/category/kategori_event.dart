import 'package:equatable/equatable.dart';
import '../../../domain/entitas/kategori.dart';



abstract class KategoriEvent extends Equatable {
  const KategoriEvent();

  @override
  List<Object> get props => [];
}

class LoadKategoriEvent extends KategoriEvent {}

class AddKategoriEvent extends KategoriEvent {
  final Kategori kategori;

  const AddKategoriEvent(this.kategori);

  @override
  List<Object> get props => [kategori];
}

class UpdateKategoriEvent extends KategoriEvent {
  final Kategori kategori;

  const UpdateKategoriEvent(this.kategori);

  @override
  List<Object> get props => [kategori];
}

class DeleteKategoriEvent extends KategoriEvent {
  final int id;

  const DeleteKategoriEvent(this.id);

  @override
  List<Object> get props => [id];
}