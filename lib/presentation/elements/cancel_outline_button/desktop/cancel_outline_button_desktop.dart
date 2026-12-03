import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'cancel_outline_button_scene.dart';
import 'package:kuick_studio_export_flutter/state/elements/cancel_outline_button/cancel_outline_button_bloc.dart';

class CancelOutlineButtonDesktop extends StatelessWidget {
  const CancelOutlineButtonDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<CancelOutlineButtonBloc, CancelOutlineButtonState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.cancelOutlineButtonScene:
            return const CancelOutlineButtonSceneDesktop();
          default:
            return const CancelOutlineButtonSceneDesktop();
        }
      },
    );
  }
}
