import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/recipe.dart';
import '../services/meal_api_service.dart';
import '../widgets/ingredient_list.dart';
import '../widgets/meal_image.dart';
import '../widgets/message_view.dart';

class RecipeScreen extends StatefulWidget {
  const RecipeScreen({super.key, required String this.mealId});

  /// Loads a random recipe instead of a specific one.
  const RecipeScreen.random({super.key}) : mealId = null;

  final String? mealId;

  @override
  State<RecipeScreen> createState() => _RecipeScreenState();
}

class _RecipeScreenState extends State<RecipeScreen> {
  final _api = const MealApiService();
  late Future<Recipe> _recipe;

  bool get _isRandom => widget.mealId == null;

  @override
  void initState() {
    super.initState();
    _recipe = _load();
  }

  Future<Recipe> _load() {
    final id = widget.mealId;
    return id == null ? _api.fetchRandomRecipe() : _api.fetchRecipe(id);
  }

  void _reload() {
    setState(() => _recipe = _load());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isRandom ? 'Random recipe' : 'Recipe'),
        actions: [
          if (_isRandom) ...[
            IconButton(
              tooltip: 'Another one',
              icon: const Icon(Icons.refresh),
              onPressed: _reload,
            ),
            const SizedBox(width: 4),
          ],
        ],
      ),
      body: FutureBuilder(
        future: _recipe,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return MessageView.error(onRetry: _reload);
          }
          return _RecipeBody(recipe: snapshot.requireData);
        },
      ),
    );
  }
}

class _RecipeBody extends StatelessWidget {
  const _RecipeBody({required this.recipe});

  final Recipe recipe;

  Future<void> _openYoutube(String url) async {
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final muted = theme.colorScheme.onSurfaceVariant;

    final subtitle = [?recipe.category, ?recipe.area].join(' · ');
    final youtubeUrl = recipe.youtubeUrl;
    final sectionStyle = textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.w600,
    );

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: AspectRatio(
            aspectRatio: 4 / 3,
            child: MealImage(url: recipe.thumbnail),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          recipe.name,
          style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
        ),
        if (subtitle.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(subtitle, style: textTheme.bodyMedium?.copyWith(color: muted)),
        ],
        if (youtubeUrl != null) ...[
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () => _openYoutube(youtubeUrl),
            icon: const Icon(Icons.play_circle_outline),
            label: const Text('Watch on YouTube'),
          ),
        ],
        const SizedBox(height: 24),
        Text('Ingredients', style: sectionStyle),
        const SizedBox(height: 10),
        IngredientList(ingredients: recipe.ingredients),
        const SizedBox(height: 24),
        Text('Instructions', style: sectionStyle),
        const SizedBox(height: 10),
        Text(
          recipe.instructions,
          style: textTheme.bodyMedium?.copyWith(height: 1.5),
        ),
      ],
    );
  }
}
