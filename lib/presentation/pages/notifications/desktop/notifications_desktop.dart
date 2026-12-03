import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'notifications_scene.dart';
import 'package:kuick_studio_export_flutter/state/pages/notifications/notifications_bloc.dart';

class NotificationsDesktop extends StatelessWidget {
  const NotificationsDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<NotificationsBloc, NotificationsState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.notificationsScene:
            return const NotificationsSceneDesktop();
          default:
            return const NotificationsSceneDesktop();
        }
      },
    );
  }
}
