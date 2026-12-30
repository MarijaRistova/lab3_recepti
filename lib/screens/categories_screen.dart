import 'package:material_ui/material_ui.dart';
import '../models/meal_category.dart';
import '../services/meal_service.dart';
import '../widgets/category_card.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() =>
      _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final MealService service = MealService();

  late Future<List<MealCategory>> categories;

  String searchQuery = '';

  @override
  void initState() {
    super.initState();
    categories = service.getCategories();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Categories'),
        centerTitle: true,
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            tooltip: 'Favorite Recipes',
            onPressed: () {
              Navigator.pushNamed(context, '/favorites');
            },
          ),
          IconButton(
            icon: const Icon(Icons.shuffle),
            tooltip: 'Recipe of the Day',
            onPressed: () {
              Navigator.pushNamed(context, '/recipe');
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search categories...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value.trim().toLowerCase();
                });
              },
            ),
          ),
          Expanded(
            child: FutureBuilder<List<MealCategory>>(
              future: categories,
              builder: (context, snapshot) {
                if (snapshot.connectionState ==
                    ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (snapshot.hasError) {
                  return const Center(
                    child: Text('Failed to load categories.'),
                  );
                }

                final allCategories =
                    snapshot.data ?? <MealCategory>[];

                final filteredCategories = allCategories
                    .where((category) => category.name
                        .toLowerCase()
                        .contains(searchQuery))
                    .toList();

                if (filteredCategories.isEmpty) {
                  return const Center(
                    child: Text('No categories found.'),
                  );
                }

                return ListView.builder(
                  itemCount: filteredCategories.length,
                  itemBuilder: (context, index) {
                    final category = filteredCategories[index];

                    return CategoryCard(
                      category: category,
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          '/meals',
                          arguments: category.name,
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}