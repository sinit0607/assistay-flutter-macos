import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'request_sent_scene.dart';
import 'package:kuick_studio_export_flutter/state/pages/request_sent/request_sent_bloc.dart';

class RequestSentDesktop extends StatelessWidget {
  const RequestSentDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<RequestSentBloc, RequestSentState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.requestSentScene:
            return const RequestSentSceneDesktop();
          default:
            return const RequestSentSceneDesktop();
        }
      },
    );
  }
}
