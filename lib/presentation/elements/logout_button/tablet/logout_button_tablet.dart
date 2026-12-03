import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'logout_button_scene.dart';
import 'package:kuick_studio_export_flutter/state/elements/logout_button/logout_button_bloc.dart';

class LogoutButtonTablet extends StatelessWidget {
  const LogoutButtonTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<LogoutButtonBloc, LogoutButtonState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.logoutButtonScene:
            return const LogoutButtonSceneTablet();
          default:
            return const LogoutButtonSceneTablet();
        }
      },
    );
  }
}
