import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/ai_recipe_bloc.dart';
import '../bloc/ai_recipe_event.dart';
import '../bloc/ai_recipe_state.dart';

class AIRecipeDraftDetailPage extends StatelessWidget {
  final Map<String, dynamic> draft;

  const AIRecipeDraftDetailPage({super.key, required this.draft});

  static const Color primaryGreen = Color(0xFFA7BE8A);
  static const Color softCream = Color(0xFFEDE3D3);
  static const Color offWhite = Color(0xFFF7F5F0);
  static const Color darkGreen = Color(0xFF6B8E55);

  @override
  Widget build(BuildContext context) {
    final ingredients = (draft['ingredients'] as String).split('|');
    final steps = (draft['steps'] as String).split('|');

    return Scaffold(
      backgroundColor: softCream,
      appBar: AppBar(
        backgroundColor: primaryGreen,
        title: const Text(
          "Detail Draft Resep",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: offWhite,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.black26),
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  draft['title'],
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  "Bahan-bahan",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),

                ...ingredients.map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text("• $item"),
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  "Langkah-langkah",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),

                ...steps.asMap().entries.map(
                  (entry) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Text("${entry.key + 1}. ${entry.value}"),
                  ),
                ),

                const SizedBox(height: 30),

                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          context.read<AIRecipeBloc>().add(
                            DeleteDraftEvent(draft['id']),
                          );
                          Navigator.pop(context);
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.red,
                          side: const BorderSide(color: Colors.red),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text("Hapus"),
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          context.read<AIRecipeBloc>().add(
                            PublishRecipeEvent(
                              title: draft['title'],
                              ingredients: ingredients,
                              steps: steps,
                              userId: 1,
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: darkGreen,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text("Publikasikan"),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
