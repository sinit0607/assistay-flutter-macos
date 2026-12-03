import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'edit_staff_scene.dart';
import 'package:kuick_studio_export_flutter/state/pages/edit_staff/edit_staff_bloc.dart';

class EditStaffDesktop extends StatelessWidget {
  const EditStaffDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<EditStaffBloc, EditStaffState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.editStaffScene:
            return const EditStaffSceneDesktop();
          default:
            return const EditStaffSceneDesktop();
        }
      },
    );
  }
}
