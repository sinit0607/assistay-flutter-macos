import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'all_requests_scene.dart';
import 'package:kuick_studio_export_flutter/state/modals/all_requests/all_requests_bloc.dart';

class AllRequestsDesktop extends StatelessWidget {
  const AllRequestsDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<AllRequestsBloc, AllRequestsState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.allRequestsScene:
            return const AllRequestsSceneDesktop();
          default:
            return const AllRequestsSceneDesktop();
        }
      },
    );
  }
}
