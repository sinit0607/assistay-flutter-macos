import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'staff_home_scene.dart';
import 'package:kuick_studio_export_flutter/state/pages/staff_home/staff_home_bloc.dart';

class StaffHomeDesktop extends StatelessWidget {
  const StaffHomeDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<StaffHomeBloc, StaffHomeState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.staffHomeScene:
            return const StaffHomeSceneDesktop();
          default:
            return const StaffHomeSceneDesktop();
        }
      },
    );
  }
}
