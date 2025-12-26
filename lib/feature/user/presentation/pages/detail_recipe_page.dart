import 'package:flutter/material.dart';
import 'package:resepkita_fe/feature/user/data/models/recipe_public_model.dart';

class RecipeDetailPage extends StatelessWidget {
  final RecipePublicModel recipe;
  final Function(int) onNavigate;

  static const Color softBackground = Color(0xFFC0DAB9);
  static const Color bottomBarColor = Color(0xFFEFEBE9);
  static const Color primaryContentColor = Color(0xFF424242);

  const RecipeDetailPage({
    super.key,
    required this.recipe,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: softBackground,

      floatingActionButton: _buildFloatingActionButton(),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,

      bottomNavigationBar: _buildBottomNavBar(context),

      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(context),
          _buildContent(),
        ],
      ),
    );
  }


  Widget _buildFloatingActionButton() {
    return FloatingActionButton(
      heroTag: null, 
      onPressed: () {},
      backgroundColor: softBackground,
      elevation: 4,
      shape: const CircleBorder(),
      child: const Icon(Icons.add, color: primaryContentColor, size: 30),
    );
  }

Widget _buildSliverAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 250,
      pinned: true,
      backgroundColor: softBackground, 
      leading: _buildBackButton(context),
      actions: [
        Container(
          margin: const EdgeInsets.only(top: 10, right: 10),
          decoration: const BoxDecoration(
            color: Colors.black54,
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: const Icon(Icons.bookmark_border, color: Colors.white),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Berhasil disimpan ke Koleksi"),
                  duration: Duration(seconds: 1),
                ),
              );
            },
          ),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Hero(
          tag: 'recipe-${recipe.idRecipe}',
          child: Image.network(
            recipe.imageUrl,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => _imageFallback(),
          ),
        ),
      ),
    );
  }

  Widget _buildBackButton(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 10, left: 10),
      decoration: const BoxDecoration(
        color: Colors.black54,
        shape: BoxShape.circle,
      ),
      child: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: () => Navigator.pop(context),
      ),
    );
  }

  Widget _imageFallback() {
    return Container(
      color: Colors.grey[300],
      alignment: Alignment.center,
      child: const Icon(Icons.fastfood, size: 50, color: Colors.grey),
    );
  }

  Widget _buildContent() {
    return SliverToBoxAdapter(
      child: Container(
        padding: const EdgeInsets.all(16),
        color: softBackground,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTitle(),
            const SizedBox(height: 10),
            _buildDescription(),
            const SizedBox(height: 30),
            _buildSteps(),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return Text(
      recipe.title,
      style: const TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }

  Widget _buildDescription() {
    return Text(
      recipe.description,
      style: TextStyle(fontSize: 16, color: Colors.grey[800]),
    );
  }

  Widget _buildSteps() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Cara Membuat:",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.grey[800],
          ),
        ),
        const SizedBox(height: 12),
        ...List.generate(recipe.steps.length, (index) {
          final langkah = recipe.steps[index];
          return _buildStepItem(index + 1, langkah);
        }),
      ],
    );
  }

  Widget _buildStepItem(int number, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 12,
            backgroundColor: primaryContentColor,
            child: Text(
              "$number",
              style: const TextStyle(color: Colors.white, fontSize: 12),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(text, style: const TextStyle(fontSize: 16)),
          ),
        ],
      ),
    );
  }


  Widget _buildBottomNavBar(BuildContext context) {
    return Container(
      height: 60,
      decoration: const BoxDecoration(
        color: bottomBarColor,
        border: Border(top: BorderSide(color: Colors.black12, width: 0.5)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Expanded(
            child: _bottomNavItem(
              icon: Icons.search,
              label: 'Cari',
              onTap: () {
                onNavigate(0);
                Navigator.popUntil(context, (route) => route.isFirst);
              },
            ),
          ),
          const SizedBox(width: 40),
          Expanded(
            child: _bottomNavItem(
              icon: Icons.book,
              label: 'Koleksi Resep',
              onTap: () {
                onNavigate(1);
                Navigator.popUntil(context, (route) => route.isFirst);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _bottomNavItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: primaryContentColor),
            Text(label, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
