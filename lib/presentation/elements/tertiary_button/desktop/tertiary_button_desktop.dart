import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'tertiary_button_scene.dart';
import 'package:kuick_studio_export_flutter/state/elements/tertiary_button/tertiary_button_bloc.dart';

class TertiaryButtonDesktop extends StatelessWidget {
  const TertiaryButtonDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<TertiaryButtonBloc, TertiaryButtonState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.tertiaryButtonScene:
            return const TertiaryButtonSceneDesktop();
          default:
            return const TertiaryButtonSceneDesktop();
        }
      },
    );
  }
}
