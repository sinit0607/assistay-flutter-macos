import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'cancel_step_scene.dart';
import 'package:kuick_studio_export_flutter/state/components/cancel_step/cancel_step_bloc.dart';

class CancelStepDesktop extends StatelessWidget {
  const CancelStepDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<CancelStepBloc, CancelStepState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.cancelStepScene:
            return const CancelStepSceneDesktop();
          default:
            return const CancelStepSceneDesktop();
        }
      },
    );
  }
}
