import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'test_scene.dart';
import 'package:kuick_studio_export_flutter/state/elements/test/test_bloc.dart';

class TestTablet extends StatelessWidget {
  const TestTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<TestBloc, TestState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.testScene:
            return const TestSceneTablet();
          default:
            return const TestSceneTablet();
        }
      },
    );
  }
}
