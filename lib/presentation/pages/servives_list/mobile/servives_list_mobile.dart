import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'servives_list_scene.dart';
import 'package:kuick_studio_export_flutter/state/pages/servives_list/servives_list_bloc.dart';

class ServivesListMobile extends StatelessWidget {
  const ServivesListMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<ServivesListBloc, ServivesListState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.servivesListScene:
            return const ServivesListSceneMobile();
          default:
            return const ServivesListSceneMobile();
        }
      },
    );
  }
}
