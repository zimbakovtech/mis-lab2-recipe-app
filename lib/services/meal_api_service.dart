import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/meal.dart';
import '../models/meal_category.dart';
import '../models/recipe.dart';

class MealApiService {
  const MealApiService();

  static const _host = 'www.themealdb.com';
  static const _basePath = '/api/json/v1/1';

  Future<List<MealCategory>> fetchCategories() async {
    final json = await _get('categories.php');
    final items = (json['categories'] as List? ?? [])
        .cast<Map<String, dynamic>>();
    return items.map(MealCategory.fromJson).toList();
  }

  Future<List<Meal>> fetchMealsByCategory(String category) async {
    final json = await _get('filter.php', {'c': category});
    return _meals(json).map(Meal.fromJson).toList();
  }

  Future<List<Recipe>> searchMeals(String query) async {
    final json = await _get('search.php', {'s': query});
    return _meals(json).map(Recipe.fromJson).toList();
  }

  Future<Recipe> fetchRecipe(String id) async {
    final json = await _get('lookup.php', {'i': id});
    return Recipe.fromJson(_meals(json).first);
  }

  Future<Recipe> fetchRandomRecipe() async {
    final json = await _get('random.php');
    return Recipe.fromJson(_meals(json).first);
  }

  Future<Map<String, dynamic>> _get(
    String endpoint, [
    Map<String, String>? query,
  ]) async {
    final uri = Uri.https(_host, '$_basePath/$endpoint', query);
    final response = await http.get(uri);
    if (response.statusCode != 200) {
      throw http.ClientException('Status ${response.statusCode}', uri);
    }
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  // "meals" is null when nothing matches.
  List<Map<String, dynamic>> _meals(Map<String, dynamic> json) {
    return (json['meals'] as List? ?? []).cast<Map<String, dynamic>>();
  }
}
