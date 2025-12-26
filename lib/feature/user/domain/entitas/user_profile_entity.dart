import 'package:equatable/equatable.dart';

class UserProfileEntity extends Equatable {
  final int id_user;
  final String name;
  final String email;
  final String role;
  final String? imagePath;

  const UserProfileEntity({
    required this.id_user,
    required this.name,
    required this.email,
    required this.role,
    this.imagePath,
  });

  @override
  List<Object?> get props => [id_user, name, email, role, imagePath];
}