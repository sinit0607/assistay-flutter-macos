import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'outline_button_scene.dart';
import 'package:kuick_studio_export_flutter/state/elements/outline_button/outline_button_bloc.dart';

class OutlineButtonTablet extends StatelessWidget {
  const OutlineButtonTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<OutlineButtonBloc, OutlineButtonState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.outlineButtonScene:
            return const OutlineButtonSceneTablet();
          default:
            return const OutlineButtonSceneTablet();
        }
      },
    );
  }
}
