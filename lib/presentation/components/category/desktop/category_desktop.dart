import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'category_scene.dart';
import 'package:kuick_studio_export_flutter/state/components/category/category_bloc.dart';

class CategoryDesktop extends StatelessWidget {
  const CategoryDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<CategoryBloc, CategoryState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.categoryScene:
            return const CategorySceneDesktop();
          default:
            return const CategorySceneDesktop();
        }
      },
    );
  }
}
