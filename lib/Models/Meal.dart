class Meal {
  final int id;
  final String name;
  final String image;
  final bool vegetarian;

  Meal({
    required this.id,
    required this.name,
    required this.image, required this.vegetarian,
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    return Meal(
      id: json['id'],
      name: json['title'],
      image: json['image'],
      vegetarian: json['vegetarian'] ?? false,
    );
  }
}