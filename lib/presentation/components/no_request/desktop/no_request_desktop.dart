import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'no_request_scene.dart';
import 'package:kuick_studio_export_flutter/state/components/no_request/no_request_bloc.dart';

class NoRequestDesktop extends StatelessWidget {
  const NoRequestDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<NoRequestBloc, NoRequestState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.noRequestScene:
            return const NoRequestSceneDesktop();
          default:
            return const NoRequestSceneDesktop();
        }
      },
    );
  }
}
