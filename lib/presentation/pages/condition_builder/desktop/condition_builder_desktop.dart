import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'condition_builder_scene.dart';
import 'package:kuick_studio_export_flutter/state/pages/condition_builder/condition_builder_bloc.dart';

class ConditionBuilderDesktop extends StatelessWidget {
  const ConditionBuilderDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<ConditionBuilderBloc, ConditionBuilderState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.conditionBuilderScene:
            return const ConditionBuilderSceneDesktop();
          default:
            return const ConditionBuilderSceneDesktop();
        }
      },
    );
  }
}
