import 'package:flutter_test/flutter_test.dart';
import 'package:rasoi/data/recipe_data.dart';

void main() {
  group('findRecipesForIngredients', () {
    test('returns every recipe when no ingredients are selected', () {
      expect(findRecipesForIngredients({}).length, sampleRecipes.length);
    });

    test('returns recipes using selected ingredients, best matches first', () {
      final matches = findRecipesForIngredients({'tomato', 'onion'});

      expect(matches.map((recipe) => recipe.id).toList(), [
        'masala-omelette',
        'paneer-curry',
        'vegetable-fried-rice',
        'jeera-potatoes',
        'tomato-garlic-pasta',
      ]);
      expect(
        matches.every(
          (recipe) => recipe.ingredientIds.any({'tomato', 'onion'}.contains),
        ),
        isTrue,
      );
    });

    test('returns an empty list when no selected ingredient has a match', () {
      expect(findRecipesForIngredients({'saffron'}), isEmpty);
    });
  });
}
