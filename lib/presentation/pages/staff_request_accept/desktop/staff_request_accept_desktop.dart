import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'staff_request_accept_scene.dart';
import 'package:kuick_studio_export_flutter/state/pages/staff_request_accept/staff_request_accept_bloc.dart';

class StaffRequestAcceptDesktop extends StatelessWidget {
  const StaffRequestAcceptDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<StaffRequestAcceptBloc, StaffRequestAcceptState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.staffRequestAcceptScene:
            return const StaffRequestAcceptSceneDesktop();
          default:
            return const StaffRequestAcceptSceneDesktop();
        }
      },
    );
  }
}
