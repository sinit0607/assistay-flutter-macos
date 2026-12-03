import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'request_page_new_scene.dart';
import 'package:kuick_studio_export_flutter/state/pages/request_page_new/request_page_new_bloc.dart';

class RequestPageNewDesktop extends StatelessWidget {
  const RequestPageNewDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<RequestPageNewBloc, RequestPageNewState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.requestPageNewScene:
            return const RequestPageNewSceneDesktop();
          default:
            return const RequestPageNewSceneDesktop();
        }
      },
    );
  }
}
