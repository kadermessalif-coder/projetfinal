class Recipe {
  final int id;
  final String name;
  final String description;
  final String image;
  final int duration;
  final String category;
  final List<String> ingredients;
  final List<String> steps;
  final bool isPersonal;

  Recipe({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
    required this.duration,
    required this.category,
    required this.ingredients,
    required this.steps,
    this.isPersonal = false,
  });
}