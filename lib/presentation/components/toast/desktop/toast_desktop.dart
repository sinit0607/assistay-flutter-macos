import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'toast_scene.dart';
import 'package:kuick_studio_export_flutter/state/components/toast/toast_bloc.dart';

class ToastDesktop extends StatelessWidget {
  const ToastDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<ToastBloc, ToastState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.toastScene:
            return const ToastSceneDesktop();
          default:
            return const ToastSceneDesktop();
        }
      },
    );
  }
}
