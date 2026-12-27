import 'package:material_ui/material_ui.dart';

import 'screens/categories_screen.dart';
import 'theme/app_theme.dart';

void main() => runApp(const RecipeApp());

class RecipeApp extends StatelessWidget {
  const RecipeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recipes',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      home: const CategoriesScreen(),
    );
  }
}
