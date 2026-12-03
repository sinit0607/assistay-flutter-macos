import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'request_card_scene.dart';
import 'package:kuick_studio_export_flutter/state/components/request_card/request_card_bloc.dart';

class RequestCardDesktop extends StatelessWidget {
  const RequestCardDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<RequestCardBloc, RequestCardState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.requestCardScene:
            return const RequestCardSceneDesktop();
          default:
            return const RequestCardSceneDesktop();
        }
      },
    );
  }
}
