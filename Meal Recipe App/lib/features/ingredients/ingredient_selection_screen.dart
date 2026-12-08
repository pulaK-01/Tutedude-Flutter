import 'package:flutter/material.dart';

import '../../data/ingredient_data.dart';
import '../../models/ingredient.dart';
import '../../shared/widgets/ingredient_chip.dart';

class IngredientSelectionScreen extends StatefulWidget {
  const IngredientSelectionScreen({
    required this.selectedIngredientIds,
    required this.onSelectionChanged,
    required this.onShowRecipes,
    super.key,
  });

  final Set<String> selectedIngredientIds;
  final ValueChanged<Set<String>> onSelectionChanged;
  final void Function(BuildContext) onShowRecipes;

  @override
  State<IngredientSelectionScreen> createState() =>
      _IngredientSelectionScreenState();
}

class _IngredientSelectionScreenState extends State<IngredientSelectionScreen> {
  late Set<String> _selectedIds;

  @override
  void initState() {
    super.initState();
    _selectedIds = Set<String>.of(widget.selectedIngredientIds);
  }

  @override
  Widget build(BuildContext context) {
    final categories = <String, List<Ingredient>>{};
    for (final ingredient in sampleIngredients) {
      categories.putIfAbsent(ingredient.category, () => []).add(ingredient);
    }

    return Scaffold(
      appBar: AppBar(title: const Text('What do you have?')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 120),
        children: [
          Text(
            'Choose ingredients',
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          Text(
            'Select everything you might like to cook with. We’ll show the closest matches first.',
            style: Theme.of(context).textTheme.bodyMedium
                ?.copyWith(color: Colors.black54),
          ),
          const SizedBox(height: 24),
          for (final entry in categories.entries) ...[
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                entry.key,
                style: Theme.of(context).textTheme.titleSmall
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
            Wrap(
              spacing: 8,
              runSpacing: 2,
              children: [
                for (final ingredient in entry.value)
                  IngredientChip(
                    ingredient: ingredient,
                    selected: _selectedIds.contains(ingredient.id),
                    onSelected: (selected) {
                      setState(() {
                        if (selected) {
                          _selectedIds.add(ingredient.id);
                        } else {
                          _selectedIds.remove(ingredient.id);
                        }
                      });
                      widget.onSelectionChanged(_selectedIds);
                    },
                  ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ],
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.all(16),
        child: FilledButton(
          onPressed: () => widget.onShowRecipes(context),
          child: Text(
            _selectedIds.isEmpty
                ? 'Browse all recipes'
                : 'Show recipes (${_selectedIds.length} selected)',
          ),
        ),
      ),
    );
  }
}
