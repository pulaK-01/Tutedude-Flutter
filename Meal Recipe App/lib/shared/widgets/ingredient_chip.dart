import 'package:flutter/material.dart';

import '../../models/ingredient.dart';

class IngredientChip extends StatelessWidget {
  const IngredientChip({
    required this.ingredient,
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final Ingredient ingredient;
  final bool selected;
  final ValueChanged<bool> onSelected;

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      avatar: Text(ingredient.icon),
      label: Text(ingredient.name),
      selected: selected,
      onSelected: onSelected,
      showCheckmark: false,
      selectedColor: Theme.of(context).colorScheme.primaryContainer,
      side: BorderSide(
        color: selected
            ? Theme.of(context).colorScheme.primary
            : const Color(0xFFE6E1D8),
      ),
    );
  }
}
