import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'all_request_new_scene.dart';
import 'package:kuick_studio_export_flutter/state/pages/all_request_new/all_request_new_bloc.dart';

class AllRequestNewDesktop extends StatelessWidget {
  const AllRequestNewDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<AllRequestNewBloc, AllRequestNewState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.allRequestNewScene:
            return const AllRequestNewSceneDesktop();
          default:
            return const AllRequestNewSceneDesktop();
        }
      },
    );
  }
}
