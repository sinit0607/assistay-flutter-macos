import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'accepted_scene.dart';
import 'package:kuick_studio_export_flutter/state/elements/accepted/accepted_bloc.dart';

class AcceptedDesktop extends StatelessWidget {
  const AcceptedDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<AcceptedBloc, AcceptedState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.acceptedScene:
            return const AcceptedSceneDesktop();
          default:
            return const AcceptedSceneDesktop();
        }
      },
    );
  }
}
