import 'package:equatable/equatable.dart';

import '../../../domain/entitas/resep_admin_entity.dart';


abstract class ResepEvent extends Equatable{
  @override
  List<Object?> get props=>[];
}

class LoadResepEvent extends ResepEvent{}

class AddResepEvent extends ResepEvent{
  final Resep resep;
  AddResepEvent(this.resep);

  @override
  List<Object?>get props=>[resep];
}

class UpdateResepEvent extends ResepEvent{
  final String namaResep;
  final Resep resep;
  UpdateResepEvent(this.namaResep, this.resep);

  @override
  List<Object?>get props=>[namaResep,resep];
}

class DeleteResepEvent extends ResepEvent{
  final String namaResep;
  DeleteResepEvent(this.namaResep);

  @override
  List<Object?>get props=>[namaResep];
}
