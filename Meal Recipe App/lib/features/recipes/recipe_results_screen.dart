import 'package:flutter/material.dart';

import '../../data/ingredient_data.dart';
import '../../data/recipe_data.dart';
import '../../models/recipe.dart';
import '../../shared/widgets/recipe_card.dart';

class RecipeResultsScreen extends StatefulWidget {
  const RecipeResultsScreen({
    required this.selectedIngredientIds,
    required this.savedRecipeIds,
    required this.onRecipeSelected,
    required this.onSavedRecipesChanged,
    super.key,
  });

  final Set<String> selectedIngredientIds;
  final Set<String> savedRecipeIds;
  final void Function(BuildContext, Recipe) onRecipeSelected;
  final ValueChanged<Set<String>> onSavedRecipesChanged;

  @override
  State<RecipeResultsScreen> createState() => _RecipeResultsScreenState();
}

class _RecipeResultsScreenState extends State<RecipeResultsScreen> {
  late Set<String> _savedIds;

  @override
  void initState() {
    super.initState();
    _savedIds = Set<String>.of(widget.savedRecipeIds);
  }

  @override
  Widget build(BuildContext context) {
    final recipes = findRecipesForIngredients(widget.selectedIngredientIds);
    final ingredientNames = sampleIngredients
        .where(
          (ingredient) => widget.selectedIngredientIds.contains(ingredient.id),
        )
        .map((ingredient) => ingredient.name)
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Recipes for you')),
      body: recipes.isEmpty
          ? const Center(
              child: Text('No recipes found. Try other ingredients.'),
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              children: [
                if (ingredientNames.isNotEmpty) ...[
                  Text(
                    'Using ${ingredientNames.join(', ')}',
                    style: Theme.of(context).textTheme.bodyMedium
                        ?.copyWith(color: Colors.black54),
                  ),
                  const SizedBox(height: 12),
                ],
                Text(
                  '${recipes.length} recipe${recipes.length == 1 ? '' : 's'} to try',
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 12),
                for (final recipe in recipes)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: RecipeCard(
                      recipe: recipe,
                      matchedIngredientCount: recipe.ingredientIds
                          .where(widget.selectedIngredientIds.contains)
                          .length,
                      isSaved: _savedIds.contains(recipe.id),
                      onTap: () => widget.onRecipeSelected(context, recipe),
                      onSaveChanged: (isSaved) {
                        setState(() {
                          if (isSaved) {
                            _savedIds.add(recipe.id);
                          } else {
                            _savedIds.remove(recipe.id);
                          }
                        });
                        widget.onSavedRecipesChanged(_savedIds);
                      },
                    ),
                  ),
              ],
            ),
    );
  }
}
