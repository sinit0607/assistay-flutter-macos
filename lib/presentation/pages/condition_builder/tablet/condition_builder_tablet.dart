import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'condition_builder_scene.dart';
import 'package:kuick_studio_export_flutter/state/pages/condition_builder/condition_builder_bloc.dart';

class ConditionBuilderTablet extends StatelessWidget {
  const ConditionBuilderTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<ConditionBuilderBloc, ConditionBuilderState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.conditionBuilderScene:
            return const ConditionBuilderSceneTablet();
          default:
            return const ConditionBuilderSceneTablet();
        }
      },
    );
  }
}
