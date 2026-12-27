import 'package:material_ui/material_ui.dart';

import '../models/meal_category.dart';
import '../services/meal_api_service.dart';
import '../widgets/category_card.dart';
import '../widgets/message_view.dart';
import '../widgets/search_field.dart';
import 'meals_screen.dart';
import 'recipe_screen.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final _api = const MealApiService();
  late Future<List<MealCategory>> _categories;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _categories = _api.fetchCategories();
  }

  void _reload() {
    setState(() => _categories = _api.fetchCategories());
  }

  void _openCategory(MealCategory category) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => MealsScreen(category: category)),
    );
  }

  void _openRandomRecipe() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const RecipeScreen.random()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipes'),
        actions: [
          IconButton(
            tooltip: 'Random recipe',
            icon: const Icon(Icons.shuffle),
            onPressed: _openRandomRecipe,
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
            child: SearchField(
              hint: 'Search categories',
              onChanged: (value) {
                setState(() => _query = value.trim().toLowerCase());
              },
            ),
          ),
          Expanded(
            child: FutureBuilder(
              future: _categories,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return MessageView.error(onRetry: _reload);
                }

                final categories = snapshot.requireData
                    .where((c) => c.name.toLowerCase().contains(_query))
                    .toList();
                if (categories.isEmpty) {
                  return const MessageView(
                    icon: Icons.search_off,
                    message: 'No categories found.',
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                  keyboardDismissBehavior: .onDrag,
                  itemCount: categories.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    return CategoryCard(
                      category: category,
                      onTap: () => _openCategory(category),
                    );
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
