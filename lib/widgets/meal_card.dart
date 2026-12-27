import 'package:lab2/models/meal_details_model.dart';
import 'package:lab2/models/meal_model.dart';
import 'package:lab2/services/api_service.dart';
import 'package:material_ui/material_ui.dart';

class MealCard extends StatelessWidget {
  final Meal meal;

  const MealCard({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final mealDetails = await _getMealDetails();

        Navigator.pushNamed(
          context,
          "/details",
          arguments: mealDetails,
        );
      },
      child: Card(
        shape: RoundedRectangleBorder(
          side: BorderSide(color: Colors.red.shade300, width: 3),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            children: [
              Expanded(child: Image.network(meal.image)),
              Divider(),
              Text(meal.name, style: TextStyle(fontSize: 20)),
            ],
          ),
        ),
      ),
    );
  }
  Future<MealDetails?> _getMealDetails() async {
    final ApiService apiService = ApiService();
    final mealDetails = await apiService.getMealDetails(meal.id);

    return mealDetails;
  }
}



