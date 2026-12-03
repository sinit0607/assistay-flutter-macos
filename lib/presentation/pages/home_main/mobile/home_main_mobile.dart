import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'home_main_scene.dart';
import 'package:kuick_studio_export_flutter/state/pages/home_main/home_main_bloc.dart';

class HomeMainMobile extends StatelessWidget {
  const HomeMainMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<HomeMainBloc, HomeMainState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.homeMainScene:
            return const HomeMainSceneMobile();
          default:
            return const HomeMainSceneMobile();
        }
      },
    );
  }
}
