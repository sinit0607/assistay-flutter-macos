import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'staff_login_scene.dart';
import 'package:kuick_studio_export_flutter/state/pages/staff_login/staff_login_bloc.dart';

class StaffLoginDesktop extends StatelessWidget {
  const StaffLoginDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<StaffLoginBloc, StaffLoginState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.staffLoginScene:
            return const StaffLoginSceneDesktop();
          default:
            return const StaffLoginSceneDesktop();
        }
      },
    );
  }
}
