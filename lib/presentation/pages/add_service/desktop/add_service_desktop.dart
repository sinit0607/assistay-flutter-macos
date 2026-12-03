import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'add_service_scene.dart';
import 'package:kuick_studio_export_flutter/state/pages/add_service/add_service_bloc.dart';

class AddServiceDesktop extends StatelessWidget {
  const AddServiceDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<AddServiceBloc, AddServiceState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.addServiceScene:
            return const AddServiceSceneDesktop();
          default:
            return const AddServiceSceneDesktop();
        }
      },
    );
  }
}
