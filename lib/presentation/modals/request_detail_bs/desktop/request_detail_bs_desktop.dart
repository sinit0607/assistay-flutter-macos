import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'request_detail_bs_scene.dart';
import 'package:kuick_studio_export_flutter/state/modals/request_detail_bs/request_detail_bs_bloc.dart';

class RequestDetailBSDesktop extends StatelessWidget {
  const RequestDetailBSDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<RequestDetailBSBloc, RequestDetailBSState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.requestDetailBSScene:
            return const RequestDetailBSSceneDesktop();
          default:
            return const RequestDetailBSSceneDesktop();
        }
      },
    );
  }
}
