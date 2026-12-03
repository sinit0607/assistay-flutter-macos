import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'shimmer_scene.dart';
import 'package:kuick_studio_export_flutter/state/components/shimmer/shimmer_bloc.dart';

class ShimmerDesktop extends StatelessWidget {
  const ShimmerDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<ShimmerBloc, ShimmerState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.shimmerScene:
            return const ShimmerSceneDesktop();
          default:
            return const ShimmerSceneDesktop();
        }
      },
    );
  }
}
