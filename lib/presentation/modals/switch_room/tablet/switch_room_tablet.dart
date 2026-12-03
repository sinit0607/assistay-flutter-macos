import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'switch_room_scene.dart';
import 'package:kuick_studio_export_flutter/state/modals/switch_room/switch_room_bloc.dart';

class SwitchRoomTablet extends StatelessWidget {
  const SwitchRoomTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<SwitchRoomBloc, SwitchRoomState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.switchRoomScene:
            return const SwitchRoomSceneTablet();
          default:
            return const SwitchRoomSceneTablet();
        }
      },
    );
  }
}
