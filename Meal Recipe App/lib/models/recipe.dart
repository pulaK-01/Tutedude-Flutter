class Recipe {
  const Recipe({
    required this.id,
    required this.name,
    required this.description,
    required this.ingredientIds,
    required this.steps,
    required this.minutes,
    required this.servings,
    required this.icon,
  });

  final String id;
  final String name;
  final String description;
  final List<String> ingredientIds;
  final List<String> steps;
  final int minutes;
  final int servings;
  final String icon;
}
