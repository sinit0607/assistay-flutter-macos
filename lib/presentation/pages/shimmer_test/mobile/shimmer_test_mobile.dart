import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'shimmer_test_scene.dart';
import 'package:kuick_studio_export_flutter/state/pages/shimmer_test/shimmer_test_bloc.dart';

class ShimmerTestMobile extends StatelessWidget {
  const ShimmerTestMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<ShimmerTestBloc, ShimmerTestState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.shimmerTestScene:
            return const ShimmerTestSceneMobile();
          default:
            return const ShimmerTestSceneMobile();
        }
      },
    );
  }
}
