import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'add_room_scene.dart';
import 'package:kuick_studio_export_flutter/state/pages/add_room/add_room_bloc.dart';

class AddRoomDesktop extends StatelessWidget {
  const AddRoomDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<AddRoomBloc, AddRoomState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.addRoomScene:
            return const AddRoomSceneDesktop();
          default:
            return const AddRoomSceneDesktop();
        }
      },
    );
  }
}
