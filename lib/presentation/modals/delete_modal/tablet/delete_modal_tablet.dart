import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'delete_modal_scene.dart';
import 'package:kuick_studio_export_flutter/state/modals/delete_modal/delete_modal_bloc.dart';

class DeleteModalTablet extends StatelessWidget {
  const DeleteModalTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<DeleteModalBloc, DeleteModalState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.deleteModalScene:
            return const DeleteModalSceneTablet();
          default:
            return const DeleteModalSceneTablet();
        }
      },
    );
  }
}
