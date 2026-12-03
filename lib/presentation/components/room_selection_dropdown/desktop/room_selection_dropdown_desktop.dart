import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'room_selection_dropdown_scene.dart';
import 'package:kuick_studio_export_flutter/state/components/room_selection_dropdown/room_selection_dropdown_bloc.dart';

class RoomSelectionDropdownDesktop extends StatelessWidget {
  const RoomSelectionDropdownDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<RoomSelectionDropdownBloc, RoomSelectionDropdownState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.roomSelectionDropdownScene:
            return const RoomSelectionDropdownSceneDesktop();
          default:
            return const RoomSelectionDropdownSceneDesktop();
        }
      },
    );
  }
}
