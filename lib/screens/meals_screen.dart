import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../models/meal_category.dart';
import '../services/meal_api_service.dart';
import '../widgets/meal_card.dart';
import '../widgets/message_view.dart';
import '../widgets/search_field.dart';
import 'recipe_screen.dart';

class MealsScreen extends StatefulWidget {
  const MealsScreen({super.key, required this.category});

  final MealCategory category;

  @override
  State<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends State<MealsScreen> {
  final _api = const MealApiService();
  late Future<List<Meal>> _meals;
  Timer? _debounce;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _meals = _load();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  Future<List<Meal>> _load() async {
    final category = widget.category.name;
    if (_query.isEmpty) return _api.fetchMealsByCategory(category);

    // search.php looks through all meals, keep only the ones from this category.
    final results = await _api.searchMeals(_query);
    return results.where((meal) => meal.category == category).toList();
  }

  void _reload() {
    setState(() => _meals = _load());
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () {
      _query = value.trim();
      _reload();
    });
  }

  void _openRecipe(Meal meal) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => RecipeScreen(mealId: meal.id)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.category.name)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
            child: SearchField(
              hint: 'Search ${widget.category.name.toLowerCase()} meals',
              onChanged: _onSearchChanged,
            ),
          ),
          Expanded(
            child: FutureBuilder(
              future: _meals,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return MessageView.error(onRetry: _reload);
                }

                final meals = snapshot.requireData;
                if (meals.isEmpty) {
                  return const MessageView(
                    icon: Icons.search_off,
                    message: 'No meals found.',
                  );
                }

                return GridView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                  keyboardDismissBehavior: .onDrag,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 0.74,
                  ),
                  itemCount: meals.length,
                  itemBuilder: (context, index) {
                    final meal = meals[index];
                    return MealCard(meal: meal, onTap: () => _openRecipe(meal));
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
