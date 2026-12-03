import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'edit_service_scene.dart';
import 'package:kuick_studio_export_flutter/state/pages/edit_service/edit_service_bloc.dart';

class EditServiceDesktop extends StatelessWidget {
  const EditServiceDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<EditServiceBloc, EditServiceState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.editServiceScene:
            return const EditServiceSceneDesktop();
          default:
            return const EditServiceSceneDesktop();
        }
      },
    );
  }
}
