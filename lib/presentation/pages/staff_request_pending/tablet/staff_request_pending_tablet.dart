import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'staff_request_detail_scene.dart';
import 'package:kuick_studio_export_flutter/state/pages/staff_request_pending/staff_request_pending_bloc.dart';

class StaffRequestPendingTablet extends StatelessWidget {
  const StaffRequestPendingTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<StaffRequestPendingBloc, StaffRequestPendingState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.staffRequestDetailScene:
            return const StaffRequestDetailSceneTablet();
          default:
            return const StaffRequestDetailSceneTablet();
        }
      },
    );
  }
}
