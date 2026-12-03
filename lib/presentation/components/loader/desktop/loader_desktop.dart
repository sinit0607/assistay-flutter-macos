import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'loader_scene.dart';
import 'package:kuick_studio_export_flutter/state/components/loader/loader_bloc.dart';

class LoaderDesktop extends StatelessWidget {
  const LoaderDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<LoaderBloc, LoaderState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.loaderScene:
            return const LoaderSceneDesktop();
          default:
            return const LoaderSceneDesktop();
        }
      },
    );
  }
}
