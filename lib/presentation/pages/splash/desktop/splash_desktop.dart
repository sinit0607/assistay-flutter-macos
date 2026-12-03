import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'splash_scene.dart';
import 'package:kuick_studio_export_flutter/state/pages/splash/splash_bloc.dart';

class SplashDesktop extends StatelessWidget {
  const SplashDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<SplashBloc, SplashState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.splashScene:
            return const SplashSceneDesktop();
          default:
            return const SplashSceneDesktop();
        }
      },
    );
  }
}
