import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'home_scene.dart';
import 'package:kuick_studio_export_flutter/state/pages/log_in/log_in_bloc.dart';

class LogInDesktop extends StatelessWidget {
  const LogInDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<LogInBloc, LogInState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.homeScene:
            return const HomeSceneDesktop();
          default:
            return const HomeSceneDesktop();
        }
      },
    );
  }
}
