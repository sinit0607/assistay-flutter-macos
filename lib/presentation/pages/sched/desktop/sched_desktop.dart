import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'sched_scene.dart';
import 'package:kuick_studio_export_flutter/state/pages/sched/sched_bloc.dart';

class SchedDesktop extends StatelessWidget {
  const SchedDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<SchedBloc, SchedState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.schedScene:
            return const SchedSceneDesktop();
          default:
            return const SchedSceneDesktop();
        }
      },
    );
  }
}
