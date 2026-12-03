import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'detail_user_scene.dart';
import 'package:kuick_studio_export_flutter/state/modals/detail_user/detail_user_bloc.dart';

class DetailUserTablet extends StatelessWidget {
  const DetailUserTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<DetailUserBloc, DetailUserState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.detailUserScene:
            return const DetailUserSceneTablet();
          default:
            return const DetailUserSceneTablet();
        }
      },
    );
  }
}
