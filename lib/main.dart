import 'package:lab2/models/category_model.dart';
import 'package:lab2/screens/details.dart';
import 'package:lab2/screens/home.dart';
import 'package:lab2/screens/meals.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meal App',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: '/',
      routes: {
        "/": (context) => const MyHomePage(title:"Meal App"),
        "/meals": (context) {
          final category = ModalRoute.of(context)!.settings.arguments as Category;
          return MealPage(category: category.name);
        },
        "/details": (context) => DetailsPage(),
      },
    );
  }
}
