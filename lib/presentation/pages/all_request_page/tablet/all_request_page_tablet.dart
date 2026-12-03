import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'all_request_page_scene.dart';
import 'package:kuick_studio_export_flutter/state/pages/all_request_page/all_request_page_bloc.dart';

class AllRequestPageTablet extends StatelessWidget {
  const AllRequestPageTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<AllRequestPageBloc, AllRequestPageState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.allRequestPageScene:
            return const AllRequestPageSceneTablet();
          default:
            return const AllRequestPageSceneTablet();
        }
      },
    );
  }
}
