import 'package:flutter/material.dart';
import 'package:resepkita_fe/feature/user/data/models/recipe_public_model.dart';
import 'package:resepkita_fe/feature/user/presentation/pages/detail_recipe_page.dart';
import 'package:resepkita_fe/feature/user/presentation/pages/home_page.dart';

class RecipeListPage extends StatelessWidget {

  final String ingredientName;
  final Function(int) onNavigate;

  static const Color primaryGreen = HomePage.primaryGreen;
  static const Color softBackground = Color(0xFFC0DAB9); 
  
  const RecipeListPage({
    super.key,
    required this.ingredientName,
    required this.onNavigate,
  });

  List<SpecificRecipe> get recipes {
    return specificRecipes[ingredientName] ?? [];
  }

void _navigateToRecipeDetail(BuildContext context, SpecificRecipe resep) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => RecipeDetailPage(
        recipeName: resep.name,
        onNavigate: onNavigate,
      ),
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    const Color primaryContentColor = Color(0xFF424242); 
    const Color buttonBackgroundColor = Color(0xFFE0E0E0); 

    return Scaffold(
      backgroundColor: softBackground,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: primaryContentColor),
          onPressed: () {
            Navigator.pop(context); 
          },
        ),
        title: Text(
          ingredientName, 
          style: const TextStyle(
            color: primaryContentColor,
            fontWeight: FontWeight.normal,
            fontSize: 20,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: primaryContentColor),
            onPressed: () {},
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: recipes.map((resep) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: SizedBox(
                height: 50,
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => _navigateToRecipeDetail(context, resep),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: buttonBackgroundColor,
                    foregroundColor: primaryContentColor,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                  ),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      resep.name,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.normal),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
      
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.white,
        elevation: 4,
        shape: const CircleBorder(),
        child: const Icon(Icons.add, color: primaryContentColor, size: 30),
      ),

      bottomNavigationBar: _buildBottomNavBar(context, primaryContentColor),
    );
  }

  Widget _buildBottomNavBar(BuildContext context, Color primaryContentColor) {
    return Container(
      height: 60,
      decoration: const BoxDecoration(
        color: Color(0xFFEFEBE9),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildBottomNavItem(
            icon: Icons.search,
            label: 'Cari',
            isSelected: true,
            color: primaryContentColor,
            onTap: () {
              onNavigate(0);
              Navigator.popUntil(context, (route) => route.isFirst);
            }
          ),
          
          const SizedBox(width: 40), 

          _buildBottomNavItem(
            icon: Icons.book,
            label: 'Koleksi Resep',
            isSelected: false,
            color: primaryContentColor,
            onTap: () {
            onNavigate(1);
            Navigator.popUntil(context, (route) => route.isFirst);
            }, 
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavItem({
    required IconData icon,
    required String label,
    required bool isSelected,
    required Color color,
    required Function() onTap,
  }) {
    return TextButton(
      onPressed: onTap,
      style: TextButton.styleFrom(
        padding: const EdgeInsets.all(0),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: color,
            size: 24,
          ),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          if (isSelected)
            Container(
              margin: const EdgeInsets.only(top: 4),
              width: 30,
              height: 2,
              color: color,
            ),
        ],
      ),
    );
  }
}
