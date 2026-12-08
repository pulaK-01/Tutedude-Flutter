import 'package:flutter/material.dart';

import '../../data/ingredient_data.dart';
import '../../models/recipe.dart';

class RecipeDetailsScreen extends StatefulWidget {
  const RecipeDetailsScreen({
    required this.recipe,
    required this.isSaved,
    required this.onSavedChanged,
    required this.onStartCooking,
    super.key,
  });

  final Recipe recipe;
  final bool isSaved;
  final ValueChanged<bool> onSavedChanged;
  final void Function(BuildContext) onStartCooking;

  @override
  State<RecipeDetailsScreen> createState() => _RecipeDetailsScreenState();
}

class _RecipeDetailsScreenState extends State<RecipeDetailsScreen> {
  late bool _isSaved;

  @override
  void initState() {
    super.initState();
    _isSaved = widget.isSaved;
  }

  @override
  Widget build(BuildContext context) {
    final ingredients = sampleIngredients
        .where((item) => widget.recipe.ingredientIds.contains(item.id))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipe details'),
        actions: [
          IconButton(
            tooltip: _isSaved ? 'Remove from saved' : 'Save recipe',
            onPressed: () {
              setState(() => _isSaved = !_isSaved);
              widget.onSavedChanged(_isSaved);
            },
            icon: Icon(_isSaved ? Icons.bookmark : Icons.bookmark_border),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(22, 8, 22, 32),
        children: [
          Container(
            height: 180,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFFE9EFE7),
              borderRadius: BorderRadius.circular(26),
            ),
            child: Text(
              widget.recipe.icon,
              style: const TextStyle(fontSize: 84),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            widget.recipe.name,
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Text(widget.recipe.description),
          const SizedBox(height: 16),
          Text(
            '${widget.recipe.minutes} min  ·  ${widget.recipe.servings} servings',
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 26),
          Text(
            'Ingredients',
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          for (final ingredient in ingredients)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Text(
                ingredient.icon,
                style: const TextStyle(fontSize: 23),
              ),
              title: Text(ingredient.name),
              trailing: const Text('to taste'),
              dense: true,
            ),
          const SizedBox(height: 14),
          FilledButton.icon(
            onPressed: () => widget.onStartCooking(context),
            icon: const Icon(Icons.play_arrow),
            label: const Text('Start cooking'),
          ),
        ],
      ),
    );
  }
}
