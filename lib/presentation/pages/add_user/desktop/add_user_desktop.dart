import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'add_user_scene.dart';
import 'package:kuick_studio_export_flutter/state/pages/add_user/add_user_bloc.dart';

class AddUserDesktop extends StatelessWidget {
  const AddUserDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<AddUserBloc, AddUserState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.addUserScene:
            return const AddUserSceneDesktop();
          default:
            return const AddUserSceneDesktop();
        }
      },
    );
  }
}
