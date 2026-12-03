import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'staff_request_scene.dart';
import 'package:kuick_studio_export_flutter/state/components/staff_request/staff_request_bloc.dart';

class StaffRequestMobile extends StatelessWidget {
  const StaffRequestMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<StaffRequestBloc, StaffRequestState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.staffRequestScene:
            return const StaffRequestSceneMobile();
          default:
            return const StaffRequestSceneMobile();
        }
      },
    );
  }
}
