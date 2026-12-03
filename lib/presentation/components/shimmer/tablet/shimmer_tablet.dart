import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'shimmer_scene.dart';
import 'package:kuick_studio_export_flutter/state/components/shimmer/shimmer_bloc.dart';

class ShimmerTablet extends StatelessWidget {
  const ShimmerTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<ShimmerBloc, ShimmerState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.shimmerScene:
            return const ShimmerSceneTablet();
          default:
            return const ShimmerSceneTablet();
        }
      },
    );
  }
}
