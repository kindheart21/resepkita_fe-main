import 'package:flutter/material.dart';
import 'package:resepkita_fe/feature/user/presentation/pages/home_page.dart';

class MyRecipe {
  final String name;
  final String imageUrl;

  MyRecipe({required this.name, required this.imageUrl});
}

final List<MyRecipe> myDummyRecipes = [
  MyRecipe(name: "Cookies", imageUrl: 'gambar/cookies.jpg'), 
];


class MyRecipesPage extends StatelessWidget {
  static const Color primaryGreen = Color(0xFF90A477); 
  static const Color softBackground = Color(0xFFEFEBE9);
  static const Color pageBackground = Color(0xFFEFEBE9);
  
  final Function(int) onNavigate; 
  final int currentNavIndex; 

  const MyRecipesPage({
    super.key, 
    required this.onNavigate,
    this.currentNavIndex = 1, 
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryGreen, 

      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: primaryGreen.withOpacity(0.9), 
        shape: const CircleBorder(),
        child: const Icon(Icons.add, color: Colors.white, size: 30),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,

      bottomNavigationBar: _buildBottomNavBar(),
      
      body: Column(
        children: [
          _buildHeader(context),
          Expanded(
            child: Container(
              color: pageBackground,
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Resep Saya",
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                            fontSize: 18,
                          ),
                    ),
                    const SizedBox(height: 15),
                    _buildMyRecipeGrid(context),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 10,
        left: 16,
        right: 16,
        bottom: 20, 
      ),
      color: primaryGreen,
      child: Column(
        children: [
          _buildAppBar(context),
          const SizedBox(height: 20),
          _buildFilterButtons(), 
        ],
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Row(
      children: [
        const CircleAvatar(
          backgroundColor: Colors.white,
          radius: 18,
          child: Text('S', style: TextStyle(color: primaryGreen, fontWeight: FontWeight.bold, fontSize: 18)),
        ),
        const SizedBox(width: 10),
        Text(
          "Koleksi Resep",
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.black,
                fontSize: 24, 
              ),
        ),
        const Spacer(),

        IconButton(
          icon: const Icon(Icons.notifications_none_outlined, color: Colors.black, size: 28),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildFilterButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        _buildFilterButton(
          label: "Tersimpan",
          icon: Icons.bookmark_border,
          isActive: false,
        ),
        const SizedBox(width: 8),

        _buildFilterButton(
          label: "Resepmu",
          icon: Icons.edit_outlined,
          isActive: true,
        ),
      ],
    );
  }

  Widget _buildFilterButton({required String label, required IconData icon, required bool isActive}) {
    return ElevatedButton(
      onPressed: () {
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: isActive ? Colors.black : Colors.white,
        foregroundColor: isActive ? Colors.white : Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        elevation: 2,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18),
          const SizedBox(width: 5),
          Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildMyRecipeGrid(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: myDummyRecipes.length, 
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, 
        crossAxisSpacing: 15,
        mainAxisSpacing: 15,
        childAspectRatio: 0.85, 
      ),
      itemBuilder: (context, index) {
        return _RecipeCard(recipe: myDummyRecipes[index]);
      },
    );
  }

  Widget _RecipeCard({required MyRecipe recipe}) {
    return GestureDetector(
      onTap: () {
      },
      child: SizedBox(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar Resep
            Expanded(
              child: Card(
                elevation: 2,
                clipBehavior: Clip.antiAlias,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                child: Image.asset(
                  recipe.imageUrl, 
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: Colors.grey[200],
                    alignment: Alignment.center,
                    child: const Icon(Icons.broken_image, color: Colors.grey, size: 40),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),

            Text(
              recipe.name,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      decoration: BoxDecoration(
        color: HomePage.bottomNavBarColor, 
        border: const Border(top: BorderSide(color: Colors.black12, width: 0.5)),
      ),
      child: BottomNavigationBar(
        onTap: onNavigate, 
        currentIndex: currentNavIndex, 
        backgroundColor: Colors.transparent, 
        elevation: 0,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey[600],
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Cari',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark),
            label: 'Koleksi Resep',
          ),
        ],
      ),
    );
  }
}
