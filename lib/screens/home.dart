import 'package:flutter/cupertino.dart';
import 'package:lab2/models/category_model.dart';
import 'package:lab2/screens/details.dart';
import 'package:lab2/services/api_service.dart';
import 'package:lab2/widgets/category_grid.dart';
import 'package:material_ui/material_ui.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  late final List<Category> _categories;
  List<Category> _filteredCategories = [];
  bool _isLoading = true;
  bool _isSearching = false;
  final ApiService _apiService = new ApiService();
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _loadCategoryList(n: 13);
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        actions: [
          TextButton(style: TextButton.styleFrom(
            backgroundColor: Colors.amberAccent,
            shape: RoundedRectangleBorder(
              borderRadius: const .all(Radius.circular(8)),
              side: BorderSide(
              color: Theme.of(context).colorScheme.primary, width: 5),
            ),
          ),onPressed: () async {
            final mealDetails = await _apiService.getRandomMeal();

            Navigator.pushNamed(
            context,
            "/details",
            arguments: mealDetails,
            );
          },child: Text('Random Meal'),)
        ],
      ),
      body: _isLoading ? const Center(child: CircularProgressIndicator())
          : Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search Category by name...',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value;
                    });
                    _filterCategory(value);
                  },
                ),
              ),
              Expanded(
                child: _filteredCategories.isEmpty && _searchQuery.isNotEmpty
                    ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.search_off, size: 64, color: Colors.grey),
                      const SizedBox(height: 16),
                      const Text(
                        'No Category found',
                        style: TextStyle(fontSize: 18, color: Colors.grey),
                      ),
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: _isSearching
                            ? null
                            : () async {
                          await _searchCategoryByName(_searchQuery);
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
                  child: CategoryGrid(categories: _filteredCategories),
                ),
              ),
            ]
      )
    );
  }
  void _filterCategory(String query) {
    setState(() {
      _searchQuery = query;
      if (query.isEmpty) {
        _filteredCategories = _categories;
      } else {
        _filteredCategories = _categories
            .where((category) =>
            category.name.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }
  Future<void> _searchCategoryByName(String name) async {
    if (name.isEmpty) return;

    setState(() {
      _isSearching = true;
    });

    final category = await _apiService.searchCategoryByName(name);

    setState(() {
      _isSearching = false;
      if (category != null) {
        _filteredCategories = [category];
      } else {
        _filteredCategories = [];
      }
    });
  }

  void _loadCategoryList({required int n}) async {
    final categoryList = await _apiService.loadCategoryList(n: n);

    setState(() {
      _categories = categoryList;
      _filteredCategories=categoryList;
      _isLoading = false;
    });
  }
}
