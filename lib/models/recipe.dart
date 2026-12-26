import 'meal.dart';

class Ingredient {
  const Ingredient({required this.name, required this.measure});

  final String name;
  final String measure;
}

class Recipe extends Meal {
  const Recipe({
    required super.id,
    required super.name,
    required super.thumbnail,
    required this.instructions,
    required this.ingredients,
    this.category,
    this.area,
    this.youtubeUrl,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    // The API returns ingredients as strIngredient1..20 / strMeasure1..20.
    final ingredients = <Ingredient>[];
    for (var i = 1; i <= 20; i++) {
      final name = _text(json['strIngredient$i']);
      if (name == null) continue;
      ingredients.add(
        Ingredient(name: name, measure: _text(json['strMeasure$i']) ?? ''),
      );
    }

    return Recipe(
      id: json['idMeal'] as String,
      name: json['strMeal'] as String,
      thumbnail: json['strMealThumb'] as String,
      instructions: _text(json['strInstructions']) ?? '',
      ingredients: ingredients,
      category: _text(json['strCategory']),
      area: _text(json['strArea']),
      youtubeUrl: _text(json['strYoutube']),
    );
  }

  final String instructions;
  final List<Ingredient> ingredients;
  final String? category;
  final String? area;
  final String? youtubeUrl;

  static String? _text(Object? value) {
    final text = (value as String?)?.trim() ?? '';
    return text.isEmpty ? null : text;
  }
}
