
import 'package:flutter/material.dart';
import 'package:lab2/models/meal_details_model.dart';
import 'package:lab2/widgets/detail_video.dart';

class DetailData extends StatelessWidget {
  final MealDetails meal;

  const DetailData({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 450,
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Information',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _infoRow('Name', meal.name.length > 32 ? meal.name.substring(0,32) : meal.name),
            _infoRow('Area', meal.area ?? ""),
            _infoRow('Country', meal.country),
            const Text(
              "Ingredients",
              style: TextStyle(color: Colors.grey, fontSize: 18),
            ),
            Text(
              meal.ingredients,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 12),
            const Text(
              "Instructions",
              style: TextStyle(color: Colors.grey, fontSize: 18),
            ),
            Text(
              meal.instructions,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            DetailVideo(videoUrl: meal.video),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 18)),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
        ],
      ),
    );
  }
}