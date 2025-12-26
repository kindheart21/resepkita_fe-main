import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

import 'package:resepkita_fe/feature/user/domain/entites/recipe_creation_entity.dart';
import 'package:resepkita_fe/feature/user/domain/repositories/user_recipe_repository.dart';

class RecipeCreationPage extends StatefulWidget {
  const RecipeCreationPage({super.key});

  @override
  State<RecipeCreationPage> createState() => _RecipeCreationPageState();
}

class _RecipeCreationPageState extends State<RecipeCreationPage> {
  final Color _backgroundColor = const Color(0xFFD9CCBE);
  final Color _cardColor = const Color(0xFFE0E0E0);
  final Color _hintTextColor = Colors.black.withOpacity(0.5);
  bool _isLoading = false;

  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  final _porsiController = TextEditingController();
  final _lamaMasakController = TextEditingController();
  final _bahanController = TextEditingController();
  final _langkahController = TextEditingController();

  String? _imagePath;

  Future<void> _showImageSourceActionSheet(BuildContext context) async {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Galeri'),
              onTap: () {
                Navigator.of(context).pop();
                _pickImage(ImageSource.gallery);
              },
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('Kamera'),
              onTap: () {
                Navigator.of(context).pop();
                _pickImage(ImageSource.camera); // Menghubungkan langsung ke Kamera
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(
        source: source,
        imageQuality: 80,
      );
      if (pickedFile != null) {
        setState(() {
          _imagePath = pickedFile.path;
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal mengakses media: $e')),
      );
    }
  }

  void _removeImage() {
    setState(() {
      _imagePath = null;
    });
  }

  void _publishRecipe() async {
    if (_titleController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Judul resep wajib diisi!')),
      );
      return;
    }

    setState(() => _isLoading = true);

    final newRecipe = RecipeCreationEntity(
      title: _titleController.text,
      description: _descController.text,
      imagePath: _imagePath,
      ingredients: _bahanController.text.split('\n').where((s) => s.isNotEmpty).toList(),
      steps: _langkahController.text,
      servingSize: int.tryParse(_porsiController.text) ?? 1,
      userId: 1,
    );

    final repository = GetIt.instance<UserRecipeRepository>();
    final result = await repository.publishRecipe(newRecipe);

    setState(() => _isLoading = false);

    result.fold(
      (failure) => ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal: ${failure.message}')),
      ),
      (_) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Resep berhasil diterbitkan ke database!')),
        );
        Navigator.pop(context);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    bool isTablet = screenWidth > 600;

    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          _buildTopButton("Simpan", isTablet, () {}),
          const SizedBox(width: 8),
          _buildTopButton("Terbitkan", isTablet, _isLoading ? null : _publishRecipe),
          const SizedBox(width: 16),
        ],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 10),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 800),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: _buildShadowContainer(
                        height: isTablet ? 380 : 280,
                        width: isTablet ? 500 : double.infinity,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            InkWell(
                              onTap: () => _showImageSourceActionSheet(context),
                              child: _imagePath != null
                                  ? ClipRRect(
                                      borderRadius: BorderRadius.circular(15),
                                      child: kIsWeb
                                          ? Image.network(_imagePath!, fit: BoxFit.cover, width: double.infinity, height: double.infinity)
                                          : Image.file(File(_imagePath!), fit: BoxFit.cover, width: double.infinity, height: double.infinity),
                                    )
                                  : Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(Icons.camera_alt_outlined, size: isTablet ? 100 : 70, color: Colors.black),
                                        const SizedBox(height: 10),
                                        _buildInnerButton("[Opsional] Foto resep"),
                                      ],
                                    ),
                            ),
                            if (_imagePath != null)
                              Positioned(
                                top: 10,
                                right: 10,
                                child: GestureDetector(
                                  onTap: _removeImage,
                                  child: Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: const BoxDecoration(
                                      color: Colors.redAccent,
                                      shape: BoxShape.circle,
                                      boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 4)],
                                    ),
                                    child: const Icon(Icons.delete, color: Colors.white, size: 20),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    _buildShadowContainer(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      child: TextField(
                        controller: _titleController,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        decoration: InputDecoration(
                            hintText: "Cookies",
                            hintStyle: TextStyle(color: _hintTextColor),
                            border: InputBorder.none,
                            isDense: true),
                      ),
                    ),
                    const SizedBox(height: 20),
                    _buildShadowContainer(
                      padding: const EdgeInsets.all(20),
                      child: TextField(
                        controller: _descController,
                        maxLines: 4,
                        textAlign: TextAlign.center,
                        decoration: InputDecoration(
                          hintText: "Deskripsi resep...",
                          hintStyle: TextStyle(color: _hintTextColor),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),

                    _buildResponsiveRow(
                      isTablet: isTablet,
                      label: "Porsi",
                      width: 180,
                      child: TextField(
                        controller: _porsiController,
                        textAlign: TextAlign.center,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                            hintText: "12-15 Orang",
                            hintStyle: TextStyle(color: _hintTextColor),
                            border: InputBorder.none,
                            isDense: true),
                      ),
                    ),
                    const SizedBox(height: 20),

                    _buildResponsiveRow(
                      isTablet: isTablet,
                      label: "Lama Memasak",
                      width: 250,
                      child: TextField(
                        controller: _lamaMasakController,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        decoration: InputDecoration(
                            hintText: "Oven: 10-12 menit pada suhu 180°C",
                            hintStyle: TextStyle(color: _hintTextColor, fontSize: 13),
                            border: InputBorder.none,
                            isDense: true),
                      ),
                    ),

                    const SizedBox(height: 30),
                    const Text("Bahan - bahan", style: TextStyle(fontSize: 18)),
                    const SizedBox(height: 15),
                    _buildShadowContainer(
                      padding: const EdgeInsets.all(20),
                      child: TextField(
                        controller: _bahanController,
                        maxLines: 8,
                        decoration: InputDecoration(
                            hintText: "Bahan utama:\n• Item 1\n• Item 2",
                            hintStyle: TextStyle(color: _hintTextColor),
                            border: InputBorder.none),
                      ),
                    ),
                    const SizedBox(height: 30),
                    const Text("Langkah - langkah", style: TextStyle(fontSize: 18)),
                    const SizedBox(height: 15),
                    _buildShadowContainer(
                      padding: const EdgeInsets.all(20),
                      child: TextField(
                        controller: _langkahController,
                        maxLines: 10,
                        decoration: InputDecoration(
                            hintText: "Jelaskan cara memasaknya...",
                            hintStyle: TextStyle(color: _hintTextColor),
                            border: InputBorder.none),
                      ),
                    ),
                    const SizedBox(height: 50),
                  ],
                ),
              ),
            ),
          ),
          if (_isLoading)
            Container(
              color: Colors.black26,
              child: const Center(child: CircularProgressIndicator()),
            ),
        ],
      ),
    );
  }

  Widget _buildResponsiveRow({
    required bool isTablet,
    required String label,
    required double width,
    required Widget child,
  }) {
    if (isTablet) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 18)),
          _buildShadowContainer(
            width: width,
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: child,
          ),
        ],
      );
    } else {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 10),
          _buildShadowContainer(
            width: width,
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: child,
          ),
        ],
      );
    }
  }

  Widget _buildTopButton(String label, bool isTablet, VoidCallback? onPressed) {
    return Container(
      width: isTablet ? 150 : 100,
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: const BoxDecoration(boxShadow: [
        BoxShadow(color: Colors.black26, offset: Offset(0, 4), blurRadius: 4)
      ]),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
            backgroundColor: _cardColor,
            foregroundColor: Colors.black,
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
        child: Text(label),
      ),
    );
  }

  Widget _buildShadowContainer({required Widget child, double? height, double? width, EdgeInsets? padding}) {
    return Container(
      height: height,
      width: width,
      padding: padding,
      decoration: BoxDecoration(
          color: _cardColor,
          borderRadius: BorderRadius.circular(15),
          boxShadow: const [
            BoxShadow(color: Colors.black26, offset: Offset(0, 5), blurRadius: 5)
          ]),
      child: child,
    );
  }

  Widget _buildInnerButton(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      decoration: BoxDecoration(
          color: _cardColor,
          borderRadius: BorderRadius.circular(10),
          boxShadow: const [
            BoxShadow(color: Colors.black26, offset: Offset(0, 2), blurRadius: 3)
          ]),
      child: Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
    );
  }
}