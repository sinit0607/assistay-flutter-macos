import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'test_scene.dart';
import 'package:kuick_studio_export_flutter/state/elements/test/test_bloc.dart';

class TestDesktop extends StatelessWidget {
  const TestDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<TestBloc, TestState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.testScene:
            return const TestSceneDesktop();
          default:
            return const TestSceneDesktop();
        }
      },
    );
  }
}
