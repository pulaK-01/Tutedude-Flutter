import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'app_routes.dart';

class RecipeApp extends StatefulWidget {
  const RecipeApp({super.key});

  @override
  State<RecipeApp> createState() => _RecipeAppState();
}

class _RecipeAppState extends State<RecipeApp> {
  final Set<String> _selectedIngredientIds = {};
  final Set<String> _savedRecipeIds = {};

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rasoi',
      theme: AppTheme.theme,
      initialRoute: AppRoutes.home,
      onGenerateRoute: (settings) => AppRoutes.generate(
        settings,
        selectedIngredientIds: _selectedIngredientIds,
        savedRecipeIds: _savedRecipeIds,

        onIngredientsChanged: (ids) {
          setState(() {
            _selectedIngredientIds
              ..clear()
              ..addAll(ids);
          });
        },
        onSavedRecipesChanged: (ids) {
          setState(() {
            _savedRecipeIds
              ..clear()
              ..addAll(ids);
          });
        },
      ),
    );
  }
}
