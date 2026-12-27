
import 'package:lab2/models/meal_details_model.dart';
import 'package:lab2/widgets/detail_data.dart';
import 'package:lab2/widgets/detail_image.dart';
import 'package:lab2/widgets/detail_title.dart';
import 'package:material_ui/material_ui.dart';

class DetailsPage extends StatelessWidget {
  const DetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final meal = ModalRoute.of(context)!.settings.arguments as MealDetails;

    return Scaffold(
      backgroundColor: Colors.red.shade50,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 50.0, left: 16.0),
              child: Align(
                alignment: Alignment.topLeft,
                child: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back, color: Colors.black),
                ),
              ),
            ),
            const SizedBox(height: 20),
            DetailImage(image: meal.image),
            const SizedBox(height: 20),
            DetailTitle(id: meal.id, name: meal.name),
            const SizedBox(height: 30),
            DetailData(meal: meal),
          ],
        ),
      ),
    );
  }
}