import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'test2_scene.dart';
import 'package:kuick_studio_export_flutter/state/pages/test2/test2_bloc.dart';

class Test2Desktop extends StatelessWidget {
  const Test2Desktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<Test2Bloc, Test2State, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.test2Scene:
            return const Test2SceneDesktop();
          default:
            return const Test2SceneDesktop();
        }
      },
    );
  }
}
