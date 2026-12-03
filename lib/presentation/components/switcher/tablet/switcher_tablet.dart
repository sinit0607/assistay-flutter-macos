import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'switcher_scene.dart';
import 'package:kuick_studio_export_flutter/state/components/switcher/switcher_bloc.dart';

class SwitcherTablet extends StatelessWidget {
  const SwitcherTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<SwitcherBloc, SwitcherState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.switcherScene:
            return const SwitcherSceneTablet();
          default:
            return const SwitcherSceneTablet();
        }
      },
    );
  }
}
