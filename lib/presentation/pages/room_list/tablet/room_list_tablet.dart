import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'room_list_scene.dart';
import 'package:kuick_studio_export_flutter/state/pages/room_list/room_list_bloc.dart';

class RoomListTablet extends StatelessWidget {
  const RoomListTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<RoomListBloc, RoomListState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.roomListScene:
            return const RoomListSceneTablet();
          default:
            return const RoomListSceneTablet();
        }
      },
    );
  }
}
