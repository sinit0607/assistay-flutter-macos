import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'new_request_scene.dart';
import 'package:kuick_studio_export_flutter/state/pages/new_request/new_request_bloc.dart';

class NewRequestDesktop extends StatelessWidget {
  const NewRequestDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<NewRequestBloc, NewRequestState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.newRequestScene:
            return const NewRequestSceneDesktop();
          default:
            return const NewRequestSceneDesktop();
        }
      },
    );
  }
}
