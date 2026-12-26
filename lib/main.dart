import 'package:material_ui/material_ui.dart';

void main() => runApp(const RecipeApp());

class RecipeApp extends StatelessWidget {
  const RecipeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Recipes',
      debugShowCheckedModeBanner: false,
      home: Scaffold(body: Center(child: Text('Recipes'))),
    );
  }
}
