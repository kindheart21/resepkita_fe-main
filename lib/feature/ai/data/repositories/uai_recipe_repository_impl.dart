import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/entities/uai_recipe.dart';
import '../../domain/repositories/uai_recipe_repository.dart';

class UaiRecipeRepositoryImpl implements UaiRecipeRepository {
  static const _key = 'draft_recipe_v1';

  @override
  Future<void> saveDraft(UaiRecipe draft) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(draft.toJson()));
  }

  @override
  Future<UaiRecipe?> loadDraft() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null) return null;
    return UaiRecipe.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  @override
  Future<void> clearDraft() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
