import 'package:lab2/models/category_model.dart';
import 'package:material_ui/material_ui.dart';

class CategoryCard extends StatelessWidget {
  final Category category;

  const CategoryCard({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, "/meals", arguments: category);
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
              Expanded(child: Image.network(category.image)),
              Divider(),
              Text(category.name, style: TextStyle(fontSize: 20)),
              Divider(),
              Text(category.description.substring(0,50), style: TextStyle(fontSize: 12)),
            ],
          ),
        ),
      ),
    );
  }
}