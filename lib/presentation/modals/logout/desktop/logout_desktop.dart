import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'logout_scene.dart';
import 'package:kuick_studio_export_flutter/state/modals/logout/logout_bloc.dart';

class LogoutDesktop extends StatelessWidget {
  const LogoutDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<LogoutBloc, LogoutState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.logoutScene:
            return const LogoutSceneDesktop();
          default:
            return const LogoutSceneDesktop();
        }
      },
    );
  }
}
