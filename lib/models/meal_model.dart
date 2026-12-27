class Meal {
  final String id;
  final String name;
  final String image;
  final String? area;
  final String country;

  Meal({
    required this.id,
    required this.name,
    required this.image,
    required this.area,
    required this.country
  });

  Meal.fromJson(Map<String, dynamic> data)
      : id=data['idMeal'],
        name=data['strMeal'],
        image = data['strMealThumb'],
        area=data['strArea'],
        country=data['strCountry'];

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'image': image,
    'area': area,
    'country': country
  };
}
