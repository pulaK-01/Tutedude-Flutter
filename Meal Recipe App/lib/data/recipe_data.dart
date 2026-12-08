import '../models/recipe.dart';

const sampleRecipes = <Recipe>[
  Recipe(
    id: 'masala-omelette',
    name: 'Masala Omelette',
    description: 'A fluffy, gently spiced omelette for any time of day.',
    ingredientIds: ['egg', 'onion', 'tomato', 'spinach'],
    steps: [
      'Finely chop the onion, tomato, and spinach.',
      'Whisk the eggs with salt and your favorite spices.',
      'Fold the vegetables into the eggs.',
      'Cook in a lightly oiled pan until set, then fold and serve.',
    ],
    minutes: 15,
    servings: 1,
    icon: '🍳',
  ),
  Recipe(
    id: 'paneer-curry',
    name: 'Homestyle Paneer Curry',
    description: 'Soft paneer in a comforting tomato and onion gravy.',
    ingredientIds: ['paneer', 'tomato', 'onion', 'garlic'],
    steps: [
      'Dice the onion and tomato, then mince the garlic.',
      'Cook the onion and garlic in a little oil until soft.',
      'Add tomato and spices; simmer until the sauce thickens.',
      'Stir in paneer and a splash of water, then simmer for five minutes.',
    ],
    minutes: 30,
    servings: 2,
    icon: '🍛',
  ),
  Recipe(
    id: 'vegetable-fried-rice',
    name: 'Quick Fried Rice',
    description: 'A speedy, savory way to turn leftover rice into dinner.',
    ingredientIds: ['rice', 'egg', 'onion', 'garlic', 'spinach'],
    steps: [
      'Break up the cooked rice and chop the onion and garlic.',
      'Scramble the egg in a hot pan, then set it aside.',
      'Stir-fry onion, garlic, and spinach until tender.',
      'Add rice and egg, season to taste, and toss until piping hot.',
    ],
    minutes: 20,
    servings: 2,
    icon: '🥘',
  ),
  Recipe(
    id: 'jeera-potatoes',
    name: 'Crispy Jeera Potatoes',
    description: 'Golden potatoes tossed with cumin and warming spices.',
    ingredientIds: ['potato', 'onion', 'garlic'],
    steps: [
      'Cut the potatoes into bite-size cubes and finely chop the onion.',
      'Parboil the potatoes until just tender, then drain well.',
      'Sizzle cumin and garlic in a pan, then add onion.',
      'Add potatoes and cook until crisp and golden on the edges.',
    ],
    minutes: 25,
    servings: 2,
    icon: '🥔',
  ),
  Recipe(
    id: 'tomato-garlic-pasta',
    name: 'Tomato Garlic Pasta',
    description: 'A simple pasta with a bright tomato and garlic sauce.',
    ingredientIds: ['pasta', 'tomato', 'garlic', 'spinach'],
    steps: [
      'Boil the pasta in salted water until just tender.',
      'Chop the tomatoes and mince the garlic.',
      'Cook garlic in a little oil, then add tomato and simmer into a sauce.',
      'Toss in the pasta and spinach until everything is coated and warm.',
    ],
    minutes: 25,
    servings: 2,
    icon: '🍝',
  ),
];

List<Recipe> findRecipesForIngredients(Set<String> ingredientIds) {
  if (ingredientIds.isEmpty) {
    return sampleRecipes;
  }

  final matches =
      sampleRecipes
          .where(
            (recipe) =>
                recipe.ingredientIds.any((id) => ingredientIds.contains(id)),
          )
          .toList()
        ..sort((a, b) {
          final matchedA = a.ingredientIds.where(ingredientIds.contains).length;
          final matchedB = b.ingredientIds.where(ingredientIds.contains).length;
          final matchCountOrder = matchedB.compareTo(matchedA);
          return matchCountOrder != 0
              ? matchCountOrder
              : sampleRecipes.indexOf(a).compareTo(sampleRecipes.indexOf(b));
        });
  return matches;
}
