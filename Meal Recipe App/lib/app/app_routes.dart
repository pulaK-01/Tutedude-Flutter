import 'package:flutter/material.dart';

import '../features/cooking/guided_cooking_screen.dart';
import '../features/home/home_screen.dart';
import '../features/ingredients/ingredient_selection_screen.dart';
import '../features/recipes/recipe_details_screen.dart';
import '../features/recipes/recipe_results_screen.dart';
import '../features/saved/saved_recipes_screen.dart';
import '../models/recipe.dart';

class AppRoutes {
  static const home = '/';
  static const ingredients = '/ingredients';
  static const recipes = '/recipes';
  static const recipeDetails = '/recipe';
  static const cooking = '/cooking';
  static const saved = '/saved';

  static Route<dynamic> generate(
    RouteSettings settings, {
    required Set<String> selectedIngredientIds,
    required Set<String> savedRecipeIds,
    required ValueChanged<Set<String>> onIngredientsChanged,
    required ValueChanged<Set<String>> onSavedRecipesChanged,
  }) {
    final page = switch (settings.name) {
      home => HomeScreen(
        onFindRecipes: (context) => Navigator.pushNamed(context, ingredients),
        onOpenSaved: (context) => Navigator.pushNamed(context, saved),
      ),
      ingredients => IngredientSelectionScreen(
        selectedIngredientIds: selectedIngredientIds,
        onSelectionChanged: onIngredientsChanged,
        onShowRecipes: (context) => Navigator.pushNamed(context, recipes),
      ),
      recipes => RecipeResultsScreen(
        selectedIngredientIds: selectedIngredientIds,
        savedRecipeIds: savedRecipeIds,
        onRecipeSelected: (context, recipe) =>
            Navigator.pushNamed(context, recipeDetails, arguments: recipe),
        onSavedRecipesChanged: onSavedRecipesChanged,
      ),
      recipeDetails => _detailsPage(
        settings.arguments,
        savedRecipeIds,
        onSavedRecipesChanged,
      ),
      cooking => _cookingPage(settings.arguments),
      saved => SavedRecipesScreen(
        savedRecipeIds: savedRecipeIds,
        onRecipeSelected: (context, recipe) =>
            Navigator.pushNamed(context, recipeDetails, arguments: recipe),
        onSavedRecipesChanged: onSavedRecipesChanged,
      ),
      _ => const Scaffold(
        body: Center(child: Text('This page could not be found.')),
      ),
    };

    return MaterialPageRoute<void>(builder: (_) => page, settings: settings);
  }

  static Widget _detailsPage(
    Object? argument,
    Set<String> savedRecipeIds,
    ValueChanged<Set<String>> onSavedRecipesChanged,
  ) {
    if (argument is! Recipe) {
      return const Scaffold(
        body: Center(child: Text('Recipe details are unavailable.')),
      );
    }
    return RecipeDetailsScreen(
      recipe: argument,
      isSaved: savedRecipeIds.contains(argument.id),
      onSavedChanged: (isSaved) {
        final updatedIds = Set<String>.of(savedRecipeIds);
        if (isSaved) {
          updatedIds.add(argument.id);
        } else {
          updatedIds.remove(argument.id);
        }
        onSavedRecipesChanged(updatedIds);
      },
      onStartCooking: (context) =>
          Navigator.pushNamed(context, cooking, arguments: argument),
    );
  }

  static Widget _cookingPage(Object? argument) {
    if (argument is! Recipe) {
      return const Scaffold(
        body: Center(child: Text('Cooking steps are unavailable.')),
      );
    }
    return GuidedCookingScreen(recipe: argument);
  }
}
