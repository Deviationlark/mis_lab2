class MealDetails {
  final String id;
  final String name;
  final String image;
  final String? area;
  final String country;
  final String ingredients;
  final String instructions;
  final String? video;

  MealDetails({
    required this.id,
    required this.name,
    required this.image,
    required this.area,
    required this.country,
    required this.ingredients,
    required this.instructions,
    required this.video
  });

  MealDetails.fromJson(Map<String, dynamic> data)
      : id = data['idMeal'],
        name = data['strMeal'],
        image = data['strMealThumb'],
        area = data['strArea'],
        country = data['strCountry'],
        instructions = data['strInstructions'],
        video = data['strYoutube'],
        ingredients = List.generate(
          20,
              (index) => data['strIngredient${index + 1}'] ?? '',
        ).where((ingredient) => ingredient.toString().trim().isNotEmpty)
            .join(', ');

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'image': image,
    'area': area,
    'country': country,
    'ingredients': ingredients,
    'instructions': instructions,
    'video': video
  };
}


