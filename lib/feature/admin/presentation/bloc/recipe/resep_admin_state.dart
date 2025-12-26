import 'package:equatable/equatable.dart';

import '../../../domain/entitas/resep_admin_entity.dart';


abstract class ResepState extends Equatable{
  @override
  List<Object?>get props=>[];

}

class ResepInit extends ResepState{}

class ResepLoading extends ResepState{}

class ResepLoaded extends ResepState{
  final List<Resep>resepList;
  ResepLoaded(this.resepList);

  @override
  List<Object?>get props=>[resepList];
}

class ResepError extends ResepState{
  final String message;
  ResepError(this.message);

  @override
  List<Object?>get props=>[message];
}