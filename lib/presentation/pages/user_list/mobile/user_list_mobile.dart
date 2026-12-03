import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'user_list_scene.dart';
import 'package:kuick_studio_export_flutter/state/pages/user_list/user_list_bloc.dart';

class UserListMobile extends StatelessWidget {
  const UserListMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<UserListBloc, UserListState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.userListScene:
            return const UserListSceneMobile();
          default:
            return const UserListSceneMobile();
        }
      },
    );
  }
}
