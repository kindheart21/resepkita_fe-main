import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:path/path.dart';
import '../../domain/entites/recipe_creation_entity.dart';
import '../models/recipe_public_model.dart';

abstract class UserRecipeRemoteDataSource {
  Future<List<RecipePublicModel>> fetchHomeRecipes();
  Future<List<RecipePublicModel>> searchRecipes(String query);
  Future<RecipePublicModel> fetchRecipeDetails(int recipeId);
  Future<List<RecipePublicModel>> fetchUserCollection(String collectionType);
  Future<void> saveRecipeToCollection(int recipeId);
  Future<void> publishRecipe(RecipeCreationEntity recipe);
}

class UserRecipeRemoteDataSourceImpl implements UserRecipeRemoteDataSource {
  final http.Client client;

  UserRecipeRemoteDataSourceImpl({required this.client});

  @override
  Future<void> publishRecipe(RecipeCreationEntity recipe) async {
    final uri = Uri.parse("https://da910717689d.ngrok-free.app/api/recipes/create");
    final request = http.MultipartRequest("POST", uri);

    request.fields['title'] = recipe.title;
    request.fields['description'] = recipe.description;
    request.fields['steps'] = recipe.steps;
    request.fields['category_id'] = "1";
    request.fields['created_by'] = recipe.userId.toString();
    request.fields['ingredients'] = recipe.ingredients.join('|||');

    if (recipe.imagePath != null) {
      final file = File(recipe.imagePath!);
      request.files.add(await http.MultipartFile.fromPath(
        'image', 
        file.path,
        filename: basename(recipe.imagePath!),
      ));
    }

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);
    final responseData = json.decode(response.body);

    if (response.statusCode == 200 || response.statusCode == 201) {
      print("Berhasil: ${responseData['message'] ?? 'Resep berhasil diterbitkan!'}");
    } else {
      String errorMessage = responseData['message'] ?? 'Gagal menerbitkan resep ke database MySQL.';
      throw Exception('Pesan Gagal: $errorMessage (Status: ${response.statusCode})');
    }
  }

  @override
  Future<List<RecipePublicModel>> fetchHomeRecipes() async {
    final response = await client.get(Uri.parse("https://da910717689d.ngrok-free.app/api/recipes"));
    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((json) => RecipePublicModel.fromJson(json)).toList();
    } else {
      throw Exception('Gagal mengambil data beranda dari server.');
    }
  }

  @override
  Future<List<RecipePublicModel>> searchRecipes(String query) async => throw UnimplementedError();

  @override
  Future<RecipePublicModel> fetchRecipeDetails(int recipeId) async => throw UnimplementedError();

  @override
  Future<List<RecipePublicModel>> fetchUserCollection(String collectionType) async => throw UnimplementedError();

  @override
  Future<void> saveRecipeToCollection(int recipeId) async {}
}