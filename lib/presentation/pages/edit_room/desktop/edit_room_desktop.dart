import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'edit_room_scene.dart';
import 'package:kuick_studio_export_flutter/state/pages/edit_room/edit_room_bloc.dart';

class EditRoomDesktop extends StatelessWidget {
  const EditRoomDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<EditRoomBloc, EditRoomState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.editRoomScene:
            return const EditRoomSceneDesktop();
          default:
            return const EditRoomSceneDesktop();
        }
      },
    );
  }
}
