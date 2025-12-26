import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../presentation/bloc/uai_recipe_bloc.dart';
import '../../presentation/bloc/uai_recipe_event.dart';
import '../../presentation/bloc/uai_recipe_state.dart';
import '../../presentation/widgets/uai_input_bar.dart';
import '../../presentation/widgets/uai_intro_text.dart';
import '../../presentation/widgets/uai_photo_action.dart';

class UaiRecipePage extends StatelessWidget {
  const UaiRecipePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UaiRecipeBloc, UaiRecipeState>(
      builder: (context, state) {
        return Stack(
          children: [
            Scaffold(
              backgroundColor: const Color(0xFFEFE2D3),
              appBar: AppBar(
                backgroundColor: const Color(0xFFEFE2D3),
                elevation: 0,
                leading: const Icon(Icons.arrow_back, color: Colors.black),
                title: const Text(
                  'Asisten Pembuat Resep',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                actions: const [
                  Padding(
                    padding: EdgeInsets.only(right: 16),
                    child: Center(
                      child: Text(
                        'Lewati',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
              body: const Padding(
                padding: EdgeInsets.all(16),
                child: UaiIntroText(),
              ),
            ),

            if (state.bottomBarMode == BottomBarMode.photoAction)
              Positioned.fill(
                child: GestureDetector(
                  onTap: () {
                    context.read<UaiRecipeBloc>().add(const ShowInputBar());
                  },
                  child: Container(color: Colors.black.withOpacity(0.55)),
                ),
              ),

            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Material(
                color: Colors.transparent,
                child: state.bottomBarMode == BottomBarMode.photoAction
                    ? UaiPhotoAction(
                        onClose: () {
                          context.read<UaiRecipeBloc>().add(
                            const ShowInputBar(),
                          );
                        },
                      )
                    : UaiInputBar(
                        onTapAdd: () {
                          context.read<UaiRecipeBloc>().add(
                            const ShowPhotoActionBar(),
                          );
                        },
                        onChanged: (value) {
                          context.read<UaiRecipeBloc>().add(
                            RecipeNameChanged(value),
                          );
                        },
                        onSend: () {},
                      ),
              ),
            ),
          ],
        );
      },
    );
  }
}
