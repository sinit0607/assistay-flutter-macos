import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'logout_staff_scene.dart';
import 'package:kuick_studio_export_flutter/state/modals/logout_staff/logout_staff_bloc.dart';

class LogoutStaffDesktop extends StatelessWidget {
  const LogoutStaffDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<LogoutStaffBloc, LogoutStaffState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.logoutStaffScene:
            return const LogoutStaffSceneDesktop();
          default:
            return const LogoutStaffSceneDesktop();
        }
      },
    );
  }
}
