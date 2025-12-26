import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/ai_recipe_bloc.dart';
import '../bloc/ai_recipe_event.dart';
import '../bloc/ai_recipe_state.dart';

class AIRecipeDraftPage extends StatefulWidget {
  const AIRecipeDraftPage({super.key});

  @override
  State<AIRecipeDraftPage> createState() => _AIRecipeDraftPageState();
}

class _AIRecipeDraftPageState extends State<AIRecipeDraftPage> {
  final Color primaryGreen = const Color(0xFFA7BE8A);
  final Color softCream = const Color(0xFFEDE3D3);
  final Color offWhite = const Color(0xFFF7F5F0);
  final Color darkGreen = const Color(0xFF6B8E55);

  @override
  void initState() {
    super.initState();
    context.read<AIRecipeBloc>().add(LoadDraftsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: softCream,
      appBar: AppBar(
        backgroundColor: primaryGreen,
        title: const Text(
          "Draft Resep",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: BlocBuilder<AIRecipeBloc, AIRecipeState>(
        builder: (context, state) {
          if (state is AIRecipeDraftLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is AIRecipeDraftLoaded) {
            if (state.drafts.isEmpty) {
              return const Center(child: Text("Belum ada draft"));
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.drafts.length,
              itemBuilder: (_, index) {
                final draft = state.drafts[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: offWhite,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.black26),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        draft['title'],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              context.read<AIRecipeBloc>().add(
                                DeleteDraftEvent(draft['id']),
                              );
                            },
                          ),

                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: darkGreen,
                            ),
                            onPressed: () {
                              context.read<AIRecipeBloc>().add(
                                PublishRecipeEvent(
                                  title: draft['title'],
                                  ingredients: draft['ingredients'].split('|'),
                                  steps: draft['steps'].split('|'),
                                  userId: 1,
                                ),
                              );
                            },
                            child: const Text("Publikasikan"),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}
