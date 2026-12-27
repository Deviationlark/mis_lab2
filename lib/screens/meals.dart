import 'package:lab2/models/category_model.dart';
import 'package:lab2/models/meal_model.dart';
import 'package:lab2/services/api_service.dart';
import 'package:lab2/widgets/category_grid.dart';
import 'package:lab2/widgets/meal_grid.dart';
import 'package:material_ui/material_ui.dart';

class MealPage extends StatefulWidget {
  const MealPage({super.key, required this.category});

  final String category;

  @override
  State<MealPage> createState() => _MealPageState();
}

class _MealPageState extends State<MealPage> {
  late final List<Meal> _meals;
  List<Meal> _filteredMeals = [];
  bool _isLoading = true;
  bool _isSearching = false;
  final ApiService _apiService = new ApiService();
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _loadMealList(category: widget.category, n: 16);
  }

  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: Text('Meals'),
        ),
        body: _isLoading ? const Center(child: CircularProgressIndicator())
            : Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search Meal by name...',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value;
                    });
                    _filterMeal(value);
                  },
                ),
              ),
              Expanded(
                child: _filteredMeals.isEmpty && _searchQuery.isNotEmpty
                    ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.search_off, size: 64, color: Colors.grey),
                      const SizedBox(height: 16),
                      const Text(
                        'No Meal found',
                        style: TextStyle(fontSize: 18, color: Colors.grey),
                      ),
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: _isSearching
                            ? null
                            : () async {
                          await _searchMealByName(_searchQuery);
                        },
                        child: _isSearching
                            ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                            : const Text('Search in API'),
                      ),
                    ],
                  ),
                )
                    : Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  child: MealGrid(meals: _filteredMeals),
                ),
              ),
            ]
        )
    );
  }
  void _filterMeal(String query) {
    setState(() {
      _searchQuery = query;
      if (query.isEmpty) {
        _filteredMeals = _meals;
      } else {
        _filteredMeals = _meals
            .where((category) =>
            category.name.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }
  Future<void> _searchMealByName(String name) async {
    if (name.isEmpty) return;

    setState(() {
      _isSearching = true;
    });

    final meal = await _apiService.searchMealByName(name);

    setState(() {
      _isSearching = false;
      if (meal != null) {
        _filteredMeals = [meal];
      } else {
        _filteredMeals = [];
      }
    });
  }

  void _loadMealList({required String category, required int n}) async {
    final mealList = await _apiService.loadMealList(category: category,n: n);

    setState(() {
      _meals = mealList;
      _filteredMeals=mealList;
      _isLoading = false;
    });
  }
}
