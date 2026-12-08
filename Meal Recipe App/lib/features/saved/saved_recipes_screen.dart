import 'package:flutter/material.dart';

import '../../data/recipe_data.dart';
import '../../models/recipe.dart';
import '../../shared/widgets/recipe_card.dart';

class SavedRecipesScreen extends StatefulWidget {
  const SavedRecipesScreen({
    required this.savedRecipeIds,
    required this.onRecipeSelected,
    required this.onSavedRecipesChanged,
    super.key,
  });

  final Set<String> savedRecipeIds;
  final void Function(BuildContext, Recipe) onRecipeSelected;
  final ValueChanged<Set<String>> onSavedRecipesChanged;

  @override
  State<SavedRecipesScreen> createState() => _SavedRecipesScreenState();
}

class _SavedRecipesScreenState extends State<SavedRecipesScreen> {
  late Set<String> _savedIds;

  @override
  void initState() {
    super.initState();
    _savedIds = Set<String>.of(widget.savedRecipeIds);
  }

  @override
  Widget build(BuildContext context) {
    final recipes = sampleRecipes
        .where((recipe) => _savedIds.contains(recipe.id))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Saved recipes')),
      body: recipes.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.bookmark_border, size: 54),
                    const SizedBox(height: 14),
                    Text(
                      'Your recipe box is empty',
                      style: Theme.of(context).textTheme.titleLarge
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 6),
                    const Text('Save recipes you love and find them here.'),
                  ],
                ),
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                for (final recipe in recipes)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: RecipeCard(
                      recipe: recipe,
                      matchedIngredientCount: 0,
                      isSaved: true,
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
