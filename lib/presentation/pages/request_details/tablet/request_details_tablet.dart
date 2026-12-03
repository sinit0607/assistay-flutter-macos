import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'request_details_scene.dart';
import 'package:kuick_studio_export_flutter/state/pages/request_details/request_details_bloc.dart';

class RequestDetailsTablet extends StatelessWidget {
  const RequestDetailsTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<RequestDetailsBloc, RequestDetailsState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.requestDetailsScene:
            return const RequestDetailsSceneTablet();
          default:
            return const RequestDetailsSceneTablet();
        }
      },
    );
  }
}
