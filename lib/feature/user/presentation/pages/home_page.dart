import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:resepkita_fe/feature/user/data/data_source/user_recipe_remote_datasource.dart';
import 'package:resepkita_fe/feature/user/data/models/recipe_public_model.dart';
import 'package:resepkita_fe/feature/user/presentation/pages/detail_recipe_page.dart';
import 'package:resepkita_fe/feature/user/presentation/pages/recipe_list_page.dart';
import 'package:resepkita_fe/feature/user/presentation/pages/search_page.dart';

class HomePage extends StatefulWidget {
  final Function(int) onNavigate;
  const HomePage({super.key, required this.onNavigate});

<<<<<<< HEAD
  static const Color primaryGreen = Color(0xFF90A477);
  static const Color softBackground = Color(0xFFEFEBE9);
  static const Color searchBarColor = Color(0xFFEAEAEA);
  static const Color bottomNavBarColor = Color(0xFFE3D0C2);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String currentSearchQuery = "Ketik bahan bahan .......";
  late Future<List<RecipePublicModel>> _recipeFuture;
  List<PopularIngredient> popularIngredients = [];
  bool isLoadingPopular = true;
  @override
  void initState() {
    super.initState();

    _recipeFuture = UserRecipeRemoteDataSource(
      client: http.Client(),
    ).fetchAllRecipes();

    _loadPopularIngredients();
  }

  Future<void> _loadPopularIngredients() async {
    try {
      final result = await UserRecipeRemoteDataSource.fetchPopularIngredients();
      setState(() {
        popularIngredients = result;
        isLoadingPopular = false;
      });
    } catch (e) {
      debugPrint(e.toString());
      setState(() => isLoadingPopular = false);
    }
  }

  void _navigateToSearchPage(BuildContext context) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SearchPage(
          initialQuery: currentSearchQuery == "Ketik bahan bahan ......."
              ? ""
              : currentSearchQuery,

          onNavigate: widget.onNavigate,
        ),
      ),
    );

    if (result != null && result is String) {
      setState(() {
        currentSearchQuery = result.isEmpty
            ? "Ketik bahan bahan ......."
            : result;
      });
    }
  }
=======
class HomePage extends StatelessWidget {
  // ✅ INI YANG KURANG (biar bisa dipakai: HomePage.routeName)
  static const String routeName = '/home';

  const HomePage({super.key});

  static const Color primaryGreen = Color(0xFF90A477);
  static const Color softBackground = Color(0xFFEFEBE9);
  static const Color searchBarColor = Color(0xFFEAEAEA);
>>>>>>> e479d78359ff0a8b4ae3f2800948859d8a22f20a

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
<<<<<<< HEAD
          //Navigator.push(
          // context,
          // MaterialPageRoute(
          //   builder: (context) => RecipeCreationPage(),
          // ),
          // );
=======
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const RecipeCreationPage(),
            ),
          );
>>>>>>> e479d78359ff0a8b4ae3f2800948859d8a22f20a
        },
        backgroundColor: HomePage.primaryGreen,
        shape: const CircleBorder(),
        child: const Icon(Icons.add, color: Colors.white, size: 30),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      bottomNavigationBar: _buildBottomNavBar(),
      body: CustomScrollView(
        slivers: [
          _buildHeaderSection(context),
          SliverList(
            delegate: SliverChildListDelegate([
              Container(
                color: HomePage.softBackground,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Text(
                        "Bahan populer",
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildResponsivePopularIngredientsGrid(context),
                    const SizedBox(height: 24),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Text(
                        "Resep Terbaru",
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildLatestRecipesList(),
                    const SizedBox(height: 80),
                  ],
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderSection(BuildContext context) {
    return SliverToBoxAdapter(
      child: Container(
        padding: EdgeInsets.only(
          top: MediaQuery.of(context).padding.top + 10,
          left: 16,
          right: 16,
          bottom: 24,
        ),
<<<<<<< HEAD
        decoration: const BoxDecoration(color: HomePage.primaryGreen),
=======
        decoration: const BoxDecoration(color: primaryGreen),
>>>>>>> e479d78359ff0a8b4ae3f2800948859d8a22f20a
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 18,
                  backgroundImage: AssetImage('gambar/profil.jpg'),
<<<<<<< HEAD
=======
                  // NOTE: Kalau image error, hapus backgroundImage saja.
                  child: Text(
                    'S',
                    style: TextStyle(
                      color: primaryGreen,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
>>>>>>> e479d78359ff0a8b4ae3f2800948859d8a22f20a
                ),
                const SizedBox(width: 10),
                Text(
                  "Cari Resep",
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.person, color: Colors.white),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ProfilePage(),
                      ), // Pastikan ProfilePage sudah dibuat
                    );
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.notifications, color: Colors.white),
                  onPressed: () {
                    // Menampilkan notifikasi sederhana (SnackBar)
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Belum ada notifikasi baru"),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                ),
              ], 
            ),
            const SizedBox(height: 20),
            _buildSearchBarPlaceholder(context), 
          ],
        ),
      ),
    );
  }

<<<<<<< HEAD
  Widget _buildSearchBarPlaceholder(BuildContext context) {
    return GestureDetector(
      onTap: () => _navigateToSearchPage(context),
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: HomePage.searchBarColor,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: Colors.black12),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          children: [
            const Icon(Icons.search, color: Colors.grey),
            const SizedBox(width: 10),
            Text(
              currentSearchQuery,
              style: TextStyle(
                color: currentSearchQuery == "Ketik bahan bahan ......."
                    ? Colors.grey[600]
                    : Colors.black,
                fontWeight: FontWeight.w400,
                fontSize: 16,
=======
  Widget _buildSearchBar(BuildContext context) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: searchBarColor,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.black12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          const Icon(Icons.search, color: Colors.grey),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: "Ketik bahan bahan .......",
                hintStyle: TextStyle(
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                ),
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResponsivePopularIngredientsGrid(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final crossAxisCount = constraints.maxWidth < 600 ? 2 : 4;

          return GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: popularIngredients.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.5,
            ),
            itemBuilder: (context, index) {
              return _ingredientCard(ingredient: popularIngredients[index]);
            },
          );
        },
      ),
    );
  }

  Widget _ingredientCard({required PopularIngredient ingredient}) {
    return Card(
      elevation: 2,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(ingredient.imageUrl, fit: BoxFit.cover),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Colors.black.withOpacity(0.6)],
                stops: const [0.5, 1.0],
>>>>>>> e479d78359ff0a8b4ae3f2800948859d8a22f20a
              ),
            ),
          ],
        ),
      ),
    );
  }

<<<<<<< HEAD
=======
  Widget _buildLatestRecipesList() {
    return SizedBox(
      height: 180,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: latestRecipes.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.only(
              left: index == 0 ? 16.0 : 8.0,
              right: index == latestRecipes.length - 1 ? 16.0 : 8.0,
            ),
            child: _latestRecipeCard(recipe: latestRecipes[index]),
          );
        },
      ),
    );
  }

  Widget _latestRecipeCard({required LatestRecipe recipe}) {
    return SizedBox(
      width: 120,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            elevation: 2,
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            child: SizedBox(
              height: 120,
              width: 120,
              child: Image.asset(recipe.imageUrl, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            recipe.name,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            recipe.time,
            style: const TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ],
      ),
    );
  }
>>>>>>> e479d78359ff0a8b4ae3f2800948859d8a22f20a

  Widget _buildBottomNavBar() {
    return BottomNavigationBar(
      onTap: widget.onNavigate, 
      backgroundColor: Colors.white,
      selectedItemColor: Colors.black,
      unselectedItemColor: Colors.grey,
      currentIndex: 0,
      showUnselectedLabels: true,
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Cari'),
        BottomNavigationBarItem(
          icon: Icon(Icons.bookmark_outline),
          label: 'Koleksi Resep',
        ),
      ],
    );
  }


  Widget _buildResponsivePopularIngredientsGrid(BuildContext context) {
    if (isLoadingPopular) {
      return const Center(child: CircularProgressIndicator());
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: popularIngredients.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.6,
        ),
        itemBuilder: (context, index) {
          return _IngredientCard(
            context,
            popularIngredients[index],
            widget.onNavigate,
          );
        },
      ),
    );
  }

  Widget _IngredientCard(
    BuildContext context,
    PopularIngredient ingredient,
    Function(int) onNavigate,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => RecipeListPage(
              ingredientName: ingredient.title,
              onNavigate: onNavigate,
            ),
          ),
        );
      },
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              ingredient.image,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  const Center(child: Icon(Icons.fastfood)),
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black.withOpacity(0.6)],
                ),
              ),
            ),
            Positioned(
              bottom: 8,
              left: 8,
              child: Text(
                ingredient.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLatestRecipesList() {
    return FutureBuilder<List<RecipePublicModel>>(
      future:
          _recipeFuture, 
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text("Gagal mengambil data: ${snapshot.error}"));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text("Tidak ada resep di database"));
        }

        final recipesFromApi = snapshot.data!;

        return SizedBox(
          height: 200, 
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: recipesFromApi.length,
            itemBuilder: (context, index) {
              final res = recipesFromApi[index];
              return Padding(
                padding: EdgeInsets.only(
                  left: index == 0 ? 16.0 : 8.0,
                  right: index == recipesFromApi.length - 1 ? 16.0 : 8.0,
                ),
                
                child: _LatestRecipeCardFromApi(recipe: res),
              );
            },
          ),
        );
      },
    );
  }

  Widget _LatestRecipeCardFromApi({required RecipePublicModel recipe}) {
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
      child: SizedBox(
        width: 140, 
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 2,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: SizedBox(
                height: 120,
                width: 140,
                
                child: Image.network(
                  recipe.imageUrl,
                  fit: BoxFit.cover,
                  
                  errorBuilder: (context, error, stackTrace) => const Center(
                    child: Icon(Icons.broken_image, color: Colors.grey),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              recipe.title, 
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const Text(
              "Baru", 
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
