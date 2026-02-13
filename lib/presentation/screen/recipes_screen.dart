import 'package:flutter/material.dart';
import 'package:recipes_dummy_json/data/service.dart';
import 'package:recipes_dummy_json/domain/model.dart';
import 'package:recipes_dummy_json/presentation/screen/details_screen.dart';

class RecipesScreen extends StatefulWidget {
  const RecipesScreen({super.key});

  @override
  State<RecipesScreen> createState() => _RecipesScreenState();
}

class _RecipesScreenState extends State<RecipesScreen> {
  List<Recipes> recipes = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadRecipes();
  }

  Future<void> loadRecipes() async {
    setState(() => isLoading = true);

    final result = await RecipesService.getRecipes(limit: 50);

    if (result != null && result.recipes != null) {
      setState(() {
        recipes = result.recipes!;
        isLoading = false;
      });
    } else {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Recipes"), centerTitle: true),
      body: ListView.builder(
        itemCount: recipes.length,
        padding: EdgeInsets.all(10),
        itemBuilder: (context, index) {
          final recipe = recipes[index];
          return GestureDetector(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context)=> RecipeDetailsScreen())),
            child: Card(
              margin: EdgeInsets.symmetric(vertical: 8, horizontal: 4),
              child: ListTile(
                leading: recipe.image != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          recipe.image!,
                          width: 80,
                          height: 80,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Container(
                                width: 80,
                                height: 80,
                                color: Colors.grey.shade200,
                                child: const Icon(
                                  Icons.restaurant_menu,
                                  size: 40,
                                ),
                              ),
                        ),
                      )
                    : Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(Icons.restaurant_menu, size: 40),
                      ),
                      title: Text(
                        recipe.name ?? 'Unknown Recipe',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      subtitle: Padding(
                        padding: EdgeInsets.only(top: 8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.public, size: 14, color: Colors.green,),
                                SizedBox(width: 4,),
                                Text(
                                  recipe.cuisine ?? 'N/A',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.grey.shade700,
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
              ),
            ),
          );
        },
      ),
    );
  }
}
