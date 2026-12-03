import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'tan_new_demo_scene.dart';
import 'package:kuick_studio_export_flutter/state/pages/tan_new_demo/tan_new_demo_bloc.dart';

class TanNewDemoDesktop extends StatelessWidget {
  const TanNewDemoDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<TanNewDemoBloc, TanNewDemoState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.tanNewDemoScene:
            return const TanNewDemoSceneDesktop();
          default:
            return const TanNewDemoSceneDesktop();
        }
      },
    );
  }
}
