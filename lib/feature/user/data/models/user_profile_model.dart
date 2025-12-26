
import 'package:resepkita_fe/feature/user/domain/entitas/user_profile_entity.dart';

class UserProfileModel extends UserProfileEntity {
  const UserProfileModel({
    required super.id_user,
    required super.name,
    required super.email,
    required super.role,
    super.imagePath,
  });

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    return UserProfileModel(
      id_user: json['id_user'] is int 
          ? json['id_user'] 
          : int.parse(json['id_user'].toString()), 

      name: json['name'] ?? '',
      email: json['email'] ?? '',
      role: json['role'] ?? 'user',
      
      imagePath: json['profile_image'] ?? '',
    );
  }
}