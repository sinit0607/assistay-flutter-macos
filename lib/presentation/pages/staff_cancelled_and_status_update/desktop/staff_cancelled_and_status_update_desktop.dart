import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'staff_cancelled_and_status_update_scene.dart';
import 'package:kuick_studio_export_flutter/state/pages/staff_cancelled_and_status_update/staff_cancelled_and_status_update_bloc.dart';

class StaffCancelledAndStatusUpdateDesktop extends StatelessWidget {
  const StaffCancelledAndStatusUpdateDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<StaffCancelledAndStatusUpdateBloc, StaffCancelledAndStatusUpdateState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.staffCancelledAndStatusUpdateScene:
            return const StaffCancelledAndStatusUpdateSceneDesktop();
          default:
            return const StaffCancelledAndStatusUpdateSceneDesktop();
        }
      },
    );
  }
}
