import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'staff_list_scene.dart';
import 'package:kuick_studio_export_flutter/state/pages/staff_list/staff_list_bloc.dart';

class StaffListDesktop extends StatelessWidget {
  const StaffListDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<StaffListBloc, StaffListState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.staffListScene:
            return const StaffListSceneDesktop();
          default:
            return const StaffListSceneDesktop();
        }
      },
    );
  }
}
