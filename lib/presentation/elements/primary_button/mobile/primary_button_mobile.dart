import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'primary_button_scene.dart';
import 'package:kuick_studio_export_flutter/state/elements/primary_button/primary_button_bloc.dart';

class PrimaryButtonMobile extends StatelessWidget {
  const PrimaryButtonMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<PrimaryButtonBloc, PrimaryButtonState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.primaryButtonScene:
            return const PrimaryButtonSceneMobile();
          default:
            return const PrimaryButtonSceneMobile();
        }
      },
    );
  }
}
