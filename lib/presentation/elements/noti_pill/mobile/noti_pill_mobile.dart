import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'noti_pill_scene.dart';
import 'package:kuick_studio_export_flutter/state/elements/noti_pill/noti_pill_bloc.dart';

class NotiPillMobile extends StatelessWidget {
  const NotiPillMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<NotiPillBloc, NotiPillState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.notiPillScene:
            return const NotiPillSceneMobile();
          default:
            return const NotiPillSceneMobile();
        }
      },
    );
  }
}
