import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'loader_button_scene.dart';
import 'package:kuick_studio_export_flutter/state/elements/loader_button/loader_button_bloc.dart';

class LoaderButtonTablet extends StatelessWidget {
  const LoaderButtonTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<LoaderButtonBloc, LoaderButtonState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.loaderButtonScene:
            return const LoaderButtonSceneTablet();
          default:
            return const LoaderButtonSceneTablet();
        }
      },
    );
  }
}
