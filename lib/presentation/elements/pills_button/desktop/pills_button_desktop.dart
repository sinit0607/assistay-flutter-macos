import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'pills_button_scene.dart';
import 'package:kuick_studio_export_flutter/state/elements/pills_button/pills_button_bloc.dart';

class PillsButtonDesktop extends StatelessWidget {
  const PillsButtonDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<PillsButtonBloc, PillsButtonState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.pillsButtonScene:
            return const PillsButtonSceneDesktop();
          default:
            return const PillsButtonSceneDesktop();
        }
      },
    );
  }
}
