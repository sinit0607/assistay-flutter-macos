import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'no_notification_scene.dart';
import 'package:kuick_studio_export_flutter/state/components/no_notification/no_notification_bloc.dart';

class NoNotificationDesktop extends StatelessWidget {
  const NoNotificationDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<NoNotificationBloc, NoNotificationState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.noNotificationScene:
            return const NoNotificationSceneDesktop();
          default:
            return const NoNotificationSceneDesktop();
        }
      },
    );
  }
}
