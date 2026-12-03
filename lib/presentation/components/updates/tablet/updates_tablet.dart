import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'updates_scene.dart';
import 'package:kuick_studio_export_flutter/state/components/updates/updates_bloc.dart';

class UpdatesTablet extends StatelessWidget {
  const UpdatesTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<UpdatesBloc, UpdatesState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.updatesScene:
            return const UpdatesSceneTablet();
          default:
            return const UpdatesSceneTablet();
        }
      },
    );
  }
}
