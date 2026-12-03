import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'edit_user_scene.dart';
import 'package:kuick_studio_export_flutter/state/pages/edit_user/edit_user_bloc.dart';

class EditUserMobile extends StatelessWidget {
  const EditUserMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<EditUserBloc, EditUserState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.editUserScene:
            return const EditUserSceneMobile();
          default:
            return const EditUserSceneMobile();
        }
      },
    );
  }
}
