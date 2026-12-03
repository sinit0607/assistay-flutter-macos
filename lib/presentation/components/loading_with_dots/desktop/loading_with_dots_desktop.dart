import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'loading_with_dots_scene.dart';
import 'package:kuick_studio_export_flutter/state/components/loading_with_dots/loading_with_dots_bloc.dart';

class LoadingWithDotsDesktop extends StatelessWidget {
  const LoadingWithDotsDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<LoadingWithDotsBloc, LoadingWithDotsState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.loadingWithDotsScene:
            return const LoadingWithDotsSceneDesktop();
          default:
            return const LoadingWithDotsSceneDesktop();
        }
      },
    );
  }
}
