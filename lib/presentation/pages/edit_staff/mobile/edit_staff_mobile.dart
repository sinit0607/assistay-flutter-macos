import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'edit_staff_scene.dart';
import 'package:kuick_studio_export_flutter/state/pages/edit_staff/edit_staff_bloc.dart';

class EditStaffMobile extends StatelessWidget {
  const EditStaffMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<EditStaffBloc, EditStaffState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.editStaffScene:
            return const EditStaffSceneMobile();
          default:
            return const EditStaffSceneMobile();
        }
      },
    );
  }
}
