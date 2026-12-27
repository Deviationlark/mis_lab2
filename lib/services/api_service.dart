import 'dart:convert';

import 'package:lab2/models/category_model.dart';
import 'package:http/http.dart' as http;
import 'package:lab2/models/meal_details_model.dart';
import 'package:lab2/models/meal_model.dart';

class ApiService {
  Future<List<Category>> loadCategoryList({required int n}) async {
    List<Category> categories = [];



    final detailResponse = await http.get(
      Uri.parse('https://www.themealdb.com/api/json/v1/1/categories.php/'),
    );


    if (detailResponse.statusCode == 200) {
      final detailData = json.decode(detailResponse.body);
      for (var i = 0;i<n;i++) {
        categories.add(Category.fromJson(detailData["categories"][i]));
      }
    }


    return categories;
  }
  Future<List<Meal>> loadMealList({required String category, required int n}) async {
    List<Meal> meals = [];



    final detailResponse = await http.get(
      Uri.parse('https://www.themealdb.com/api/json/v1/1/filter.php?c=$category'),
    );


    if (detailResponse.statusCode == 200) {
      final detailData = json.decode(detailResponse.body);
      for (var i = 0; i < n; i++) {
        meals.add(Meal.fromJson(detailData["meals"][i]));
      }
    }


    return meals;
  }
  Future<Category?> searchCategoryByName(String name) async {
    try {
      final response = await http.get(
        Uri.parse('https://pokeapi.co/api/v2/pokemon/${name.toLowerCase()}'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return Category.fromJson(data);
      }
      return null;
    } catch (e) {
      return null;
    }
  }
  Future<Meal?> searchMealByName(String name) async {
    try {
      final response = await http.get(
        Uri.parse('https://www.themealdb.com/api/json/v1/1/search.php?s=$name'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return Meal.fromJson(data);
      }
      return null;
    } catch (e) {
      return null;
    }
  }
  Future<MealDetails?> getMealDetails(String id) async {
    try {
      final response = await http.get(
        Uri.parse('https://www.themealdb.com/api/json/v1/1/lookup.php?i=$id'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return MealDetails.fromJson(data["meals"][0]);
      }
      return null;
    } catch (e) {
      return null;
    }
  }
  Future<MealDetails?> getRandomMeal() async {
    try {
      final response = await http.get(
        Uri.parse('https://www.themealdb.com/api/json/v1/1/random.php'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return MealDetails.fromJson(data["meals"][0]);
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}


