import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:path/path.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

import 'package:resepkita_fe/feature/user/data/models/recipe_public_model.dart';
import 'package:resepkita_fe/feature/user/data/models/user_profile_model.dart';
import 'package:resepkita_fe/feature/user/domain/entitas/recipe_creation_entity.dart';
import 'package:resepkita_fe/feature/user/domain/entitas/user_profile_entity.dart';

abstract class AppRemoteDataSource {
  Future<UserProfileModel> getUserProfile(int idUser);
  Future<void> updateUserProfile(UserProfileEntity user);

  Future<void> publishRecipe(RecipeCreationEntity recipe);
  Future<List<RecipePublicModel>> fetchHomeRecipes();
  Future<RecipePublicModel> fetchRecipeDetails(int recipeId);
  Future<List<RecipePublicModel>> searchRecipes(String query);
  Future<void> saveRecipeToCollection(int recipeId);
}

class AppRemoteDataSourceImpl implements AppRemoteDataSource {
  final http.Client client;

  final String _baseUrl = "https://0517c70faaf5.ngrok-free.app/api";

  AppRemoteDataSourceImpl({required this.client});

  Map<String, String> get _headers => {'Accept': 'application/json'};


  @override
  Future<UserProfileModel> getUserProfile(int idUser) async {
    final response = await client.get(
      Uri.parse("$_baseUrl/users/$idUser"),
      headers: _headers,
    );

    if (response.statusCode == 200) {
      return UserProfileModel.fromJson(json.decode(response.body));
    } else {
      throw Exception('Gagal memuat profil (Status: ${response.statusCode})');
    }
  }

  @override
  Future<void> updateUserProfile(UserProfileEntity user) async {
    final uri = Uri.parse("$_baseUrl/users/update/${user.id_user}");
    var request = http.MultipartRequest('POST', uri);
    
    request.headers.addAll(_headers);
    request.fields['name'] = user.name;
    request.fields['email'] = user.email;

    if (user.imagePath != null && user.imagePath!.isNotEmpty) {
      if (!user.imagePath!.contains('http') && !user.imagePath!.contains('uploads/')) {
        request.files.add(
          await http.MultipartFile.fromPath('profile_image', user.imagePath!)
        );
      }
    }

    final response = await http.Response.fromStream(await request.send());

    if (response.statusCode != 200 && response.statusCode != 201) {
      final errorData = json.decode(response.body);
      throw Exception(errorData['messages'] ?? 'Gagal update profil');
    }
  }


  @override
  Future<void> publishRecipe(RecipeCreationEntity recipe) async {
    final uri = Uri.parse("$_baseUrl/recipes/create");
    final request = http.MultipartRequest("POST", uri);

    request.headers.addAll(_headers);
    request.fields['title'] = recipe.title;
    request.fields['description'] = recipe.description;
    request.fields['steps'] = recipe.steps;
    request.fields['category_id'] = "1"; 
    request.fields['created_by'] = recipe.userId.toString(); 
    request.fields['ingredients'] = recipe.ingredients.join('|||');

    if (recipe.imagePath != null && !kIsWeb) {
      final file = File(recipe.imagePath!);
      request.files.add(await http.MultipartFile.fromPath(
        'image', 
        file.path,
        filename: basename(recipe.imagePath!),
      ));
    }

    final response = await http.Response.fromStream(await request.send());

    if (response.statusCode != 200 && response.statusCode != 201) {
      final responseData = json.decode(response.body);
      throw Exception(responseData['message'] ?? 'Gagal publish resep.');
    }
  }

  @override
  Future<List<RecipePublicModel>> fetchHomeRecipes() async {
    final response = await client.get(
      Uri.parse("$_baseUrl/recipes"),
      headers: _headers,
    );

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((item) => RecipePublicModel.fromJson(item)).toList();
    } else {
      throw Exception('Gagal memuat resep.');
    }
  }

  @override
  Future<RecipePublicModel> fetchRecipeDetails(int recipeId) async {
    final response = await client.get(
      Uri.parse("$_baseUrl/recipes/$recipeId"),
      headers: _headers,
    );

    if (response.statusCode == 200) {
      return RecipePublicModel.fromJson(json.decode(response.body));
    } else {
      throw Exception('Gagal memuat detail resep.');
    }
  }

  @override
  Future<List<RecipePublicModel>> searchRecipes(String query) async {
    final response = await client.get(
      Uri.parse("$_baseUrl/recipes/search?query=$query"),
      headers: _headers,
    );

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((item) => RecipePublicModel.fromJson(item)).toList();
    } else {
      throw Exception('Gagal mencari resep.');
    }
  }

  @override
  Future<void> saveRecipeToCollection(int recipeId) async {
    final response = await client.post(
      Uri.parse("$_baseUrl/recipes/save/$recipeId"),
      headers: _headers,
    );

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception('Gagal menyimpan resep ke koleksi.');
    }
  }
}