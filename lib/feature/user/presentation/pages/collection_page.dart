import 'package:flutter/material.dart';
import 'package:http/http.dart' as http; 
import 'package:resepkita_fe/feature/user/data/data_source/user_recipe_remote_datasource.dart';
import 'package:resepkita_fe/feature/user/data/models/recipe_public_model.dart';
import 'package:resepkita_fe/feature/user/presentation/pages/detail_recipe_page.dart';
import 'package:resepkita_fe/feature/user/presentation/pages/home_page.dart';

class CollectionPage extends StatefulWidget {
  static const Color primaryGreen = Color(0xFF90A477); 
  static const Color softBackground = Color(0xFFEFEBE9); 
  final Function(int) onNavigate; 

  const CollectionPage({super.key, required this.onNavigate});

  @override
  State<CollectionPage> createState() => _CollectionPageState();
}

class _CollectionPageState extends State<CollectionPage> {
  int _currentTab = 0; 
  
  late Future<List<RecipePublicModel>> _savedRecipesFuture;

  @override
  void initState() {
    super.initState();
    _savedRecipesFuture = UserRecipeRemoteDataSource(client: http.Client()).fetchSavedRecipes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CollectionPage.primaryGreen,
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: CollectionPage.primaryGreen.withOpacity(0.9),
        shape: const CircleBorder(),
        child: const Icon(Icons.add, color: Colors.white, size: 30),
      ),
      bottomNavigationBar: _buildBottomNavBar(),
      body: Column(
        children: [
          _buildHeader(context),
          Expanded(
            child: Container(
              color: CollectionPage.softBackground, 
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
                child: _buildBodyContent(context),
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
        left: 16, right: 16, bottom: 20,
      ),
      color: CollectionPage.primaryGreen,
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
          child: Text('S', style: TextStyle(color: CollectionPage.primaryGreen, fontWeight: FontWeight.bold)),
        ),
        const SizedBox(width: 10),
        const Text("Koleksi Resep", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
        const Spacer(),
        IconButton(icon: const Icon(Icons.notifications_none_outlined), onPressed: () {}),
      ],
    );
  }

  Widget _buildFilterButtons() {
    return Row(
      children: [
        Expanded(child: _buildFilterButton("Tersimpan", Icons.bookmark_border, _currentTab == 0, () => setState(() => _currentTab = 0))),
        const SizedBox(width: 8),
        Expanded(child: _buildFilterButton("Resepmu", Icons.edit_outlined, _currentTab == 1, () => setState(() => _currentTab = 1))),
      ],
    );
  }

  Widget _buildFilterButton(String label, IconData icon, bool isActive, VoidCallback onTap) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: isActive ? Colors.black : Colors.white,
        foregroundColor: isActive ? Colors.white : Colors.black,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [Icon(icon, size: 18), const SizedBox(width: 5), Text(label)],
      ),
    );
  }

  Widget _buildBodyContent(BuildContext context) {
    String title = _currentTab == 0 ? "Resep Tersimpan" : "Resep Saya";
      return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        const SizedBox(height: 15),
          
          FutureBuilder<List<RecipePublicModel>>(
            future: _savedRecipesFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              } else if (snapshot.hasError) {
                return Center(child: Text("Error: ${snapshot.error}"));
              } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const Center(child: Text("Belum ada resep tersimpan"));
              }

              final recipes = snapshot.data!;
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: recipes.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: 0.75,
                ),
                itemBuilder: (context, index) {
                  return _RecipeCardApi(recipe: recipes[index]);
                },
              );
            },
          ),
          const SizedBox(height: 50),
        ],
      );
    }

  Widget _RecipeCardApi({required RecipePublicModel recipe}) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => RecipeDetailPage(
              recipe: recipe,
              onNavigate: widget.onNavigate,
            ),
          ),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Card(
              elevation: 2,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              child: Image.network( 
                recipe.imageUrl,
                fit: BoxFit.cover,
                width: double.infinity,
                errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            recipe.title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const Text("Baru saja disimpan", style: TextStyle(color: Colors.grey, fontSize: 12)),
        ],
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
        onTap: widget.onNavigate,
        currentIndex: 1, 
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey[600],
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Cari'),
          BottomNavigationBarItem(icon: Icon(Icons.bookmark), label: 'Koleksi Resep'),
        ],
      ),
    );
  }
}