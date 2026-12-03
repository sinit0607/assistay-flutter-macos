import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'add_staff_scene.dart';
import 'package:kuick_studio_export_flutter/state/pages/add_staff/add_staff_bloc.dart';

class AddStaffTablet extends StatelessWidget {
  const AddStaffTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<AddStaffBloc, AddStaffState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.addStaffScene:
            return const AddStaffSceneTablet();
          default:
            return const AddStaffSceneTablet();
        }
      },
    );
  }
}
