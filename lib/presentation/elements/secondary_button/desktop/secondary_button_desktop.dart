import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'secondary_button_scene.dart';
import 'package:kuick_studio_export_flutter/state/elements/secondary_button/secondary_button_bloc.dart';

class SecondaryButtonDesktop extends StatelessWidget {
  const SecondaryButtonDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<SecondaryButtonBloc, SecondaryButtonState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.secondaryButtonScene:
            return const SecondaryButtonSceneDesktop();
          default:
            return const SecondaryButtonSceneDesktop();
        }
      },
    );
  }
}
